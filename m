From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: fix build by pinning python to 3.11
Date: Thu, 11 Jul 2024 15:17:41 +0000
Message-ID: <326311.c2223218402@nixpkgs.nixlore.dev>
In-Reply-To: <326311@nixpkgs.nixlore.dev>
References: <326311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326311#issuecomment-2223218402
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unclear why but I was also able to build on aarch64-darwin with this PR, so if it's merged should also close #315667

Looking at the error message in your issue, I'm pretty sure it was solved by #323588.
