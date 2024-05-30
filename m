From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:15:25 +0000
Message-ID: <315874.c2139895449@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2139895449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docs do not allow `pkgs` references since they would prevent the docs from being cacheable. You need to include `defaultText` for the manual when you use a restricted value in `default`.
