From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ddclient: race condition (in systemd?)
Date: Sun, 25 May 2025 10:02:21 +0000
Message-ID: <350408.c2907732440@nixpkgs.nixlore.dev>
In-Reply-To: <350408@nixpkgs.nixlore.dev>
References: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408#issuecomment-2907732440
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still facing this issue with 25.05. It seems to occur every time I have larger updates. Also, while looking into other packages and issues I found the same problem for `glance` here: #409348
