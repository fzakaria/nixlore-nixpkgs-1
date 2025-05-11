From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: set SOURCE_DATE_EPOCH if the file exists
Date: Sun, 11 May 2025 07:03:57 +0000
Message-ID: <405533.c2869544477@nixpkgs.nixlore.dev>
In-Reply-To: <405533@nixpkgs.nixlore.dev>
References: <405533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405533#issuecomment-2869544477
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding the `hasEpochFile` argument, why not simply check for the existence of the file and act accordingly? Sure, that doesn't allow us to use it in `passthru`, but is the passthru value used for anything?
