From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ppp: adopt, cleanups, add systemd sd-notify & PAM support
Date: Sat, 21 Dec 2024 06:37:01 +0000
Message-ID: <366940.c2558022611@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940#issuecomment-2558022611
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like module adoption is using `pkgs` outside of the scope called with this parameter?
