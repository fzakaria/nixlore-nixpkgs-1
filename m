From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in `libde265` in `gst-discoverer-1.0`
Date: Mon, 20 Nov 2023 07:54:10 +0000
Message-ID: <267118.c1818402072@nixpkgs.nixlore.dev>
In-Reply-To: <267118@nixpkgs.nixlore.dev>
References: <267118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267118#issuecomment-1818402072
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PJungkamp have you tried rebuilding dec265 with  `hardeningDisable = [ "fortify3" ];`

it's possible it's still a bug in dec265
