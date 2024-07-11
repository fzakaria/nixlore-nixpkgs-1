From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: fix build by pinning python to 3.11
Date: Thu, 11 Jul 2024 15:29:25 +0000
Message-ID: <326311.c2223249683@nixpkgs.nixlore.dev>
In-Reply-To: <326311@nixpkgs.nixlore.dev>
References: <326311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326311#issuecomment-2223249683
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird that might be part of the issue (I [tried the same thing](https://github.com/NixOS/nixpkgs/issues/315667#issuecomment-2143885921) and it didn't work), but I don't think it's the whole story -- I get the same build failure on current master, but succeeds when I build from this PR.
