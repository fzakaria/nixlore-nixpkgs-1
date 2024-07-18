From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: fix GParted not running on Wayland
Date: Thu, 18 Jul 2024 05:17:02 +0000
Message-ID: <328086.c2235384618@nixpkgs.nixlore.dev>
In-Reply-To: <328086@nixpkgs.nixlore.dev>
References: <328086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328086#issuecomment-2235384618
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The polkit file for GParted specifies the exact path to GParted, so you need to install GParted with `environment.systemPackages`, you can't run it standalone
