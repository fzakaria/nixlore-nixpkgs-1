From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Wed, 26 Jun 2024 17:02:18 +0000
Message-ID: <321649.c2192219706@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#issuecomment-2192219706
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the users of this package are going to use all parts of this package at some point so I wouldn't concern yourself with the download sizes for Hydra, but rather worry about splitting the package up into outputs so users can use relevant parts for their usecases instead of downloading the entire `src`, and the host files seems to be where the big file sizes are coming from anyways, seemingly averaging around 3MBs per host file.
