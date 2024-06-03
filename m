From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-sensors-plugin: Enable xnvctrl by default
Date: Mon, 03 Jun 2024 09:17:14 +0000
Message-ID: <316744.c2144699424@nixpkgs.nixlore.dev>
In-Reply-To: <316744@nixpkgs.nixlore.dev>
References: <316744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316744#issuecomment-2144699424
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the commit message and documented why `--enable-xnvctrl` needs to be explicitly passed.

@ofborg build xfce.xfce4-sensors-plugin
