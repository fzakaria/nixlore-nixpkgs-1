From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: remove legacy DDX
Date: Thu, 26 Sep 2024 08:34:40 +0000
Message-ID: <344600.c2376304763@nixpkgs.nixlore.dev>
In-Reply-To: <344600@nixpkgs.nixlore.dev>
References: <344600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344600#issuecomment-2376304763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe start by throwing a warning when used in `services.xserver.videoDrivers`?
