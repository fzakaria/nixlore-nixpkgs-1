From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 24 Feb 2024 20:58:19 +0000
Message-ID: <278162.c1962730041@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1962730041
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Can't exec "wget": No such file or directory at ./results/apt-mirror/bin/apt-mirror line 266.`

as per my previous comment, should we wrap apt-mirror so that it can find wget ?
