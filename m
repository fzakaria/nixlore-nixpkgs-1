From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: dev/vboxdrv and sbin/vboxconfig missing
Date: Fri, 16 May 2025 18:17:29 +0000
Message-ID: <407689.c2887394974@nixpkgs.nixlore.dev>
In-Reply-To: <407689@nixpkgs.nixlore.dev>
References: <407689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407689#issuecomment-2887394974
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`environment.systemPackages = [ pkgs.virtualbox ]` should be removed. Afterwards reboot your system
