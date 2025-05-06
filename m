From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11-protobuf: unbreak
Date: Tue, 06 May 2025 20:42:34 +0000
Message-ID: <404719.c2855926164@nixpkgs.nixlore.dev>
In-Reply-To: <404719@nixpkgs.nixlore.dev>
References: <404719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404719#issuecomment-2855926164
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I can do that. I think it is better to merge that first, so will mark this a draft in the meantime.

As for rebasing, I think this package doesn´t need to be pinned within or-tools right? Since the package itself is quite strict on the protobuf it requires.
