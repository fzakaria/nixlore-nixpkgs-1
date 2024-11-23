From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Sat, 23 Nov 2024 23:29:24 +0000
Message-ID: <358116.c2495689167@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2495689167
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that with this change, the forked libgit2 produces `.dylib` outputs instead of a `.a`. And, I dunno why that fixes the issue on x86_64-darwin, but, it seems to.
