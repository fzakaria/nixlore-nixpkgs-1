From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Wed, 18 Sep 2024 21:41:09 +0000
Message-ID: <337438.c2359454724@nixpkgs.nixlore.dev>
In-Reply-To: <337438@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#issuecomment-2359454724
X-GitHub-Login: FilipeS0usa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this is somewhat frowned upon, as this is a proprietary project, we may need to use an FHS here.

@SigmaSquadron I think we are already using FHS. When we call `appimageTools.wrapType2 {};` we are creating a FHS environment you can check the [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-appimageTools).
