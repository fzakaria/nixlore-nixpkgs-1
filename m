From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystemd: No longer broken on aarch64-linux
Date: Fri, 26 Apr 2024 09:42:36 +0000
Message-ID: <306910.c2079023059@nixpkgs.nixlore.dev>
In-Reply-To: <306910@nixpkgs.nixlore.dev>
References: <306910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306910#issuecomment-2079023059
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 looking at ofborg logs, looks like systemd ( not the python package )  is not supported on darwin
