From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: disable native compilation on Darwin"
Date: Tue, 08 Jul 2025 21:20:48 +0000
Message-ID: <423403.c3050333403@nixpkgs.nixlore.dev>
In-Reply-To: <423403@nixpkgs.nixlore.dev>
References: <423403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423403#issuecomment-3050333403
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I can verify that this works on an aarch64-darwin system.
> 
> ---
> 
> I do not think this is fixed by the libarchive 3.8.0 bump though.  That bump is unlikely to solve the duplicated RPATH issue.

It would be interesting to understand what fixed the issue though. Just to know :)
