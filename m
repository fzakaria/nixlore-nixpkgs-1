From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangohud: 0.7.2 -> 0.8.0
Date: Wed, 12 Feb 2025 16:57:10 +0000
Message-ID: <381317.c2654322234@nixpkgs.nixlore.dev>
In-Reply-To: <381317@nixpkgs.nixlore.dev>
References: <381317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381317#issuecomment-2654322234
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm that mangohud is not loading correctly on opengl games, like minecraft. I have it in my config like so: https://gitlab.com/fazzi/nixohess/-/blob/main/home/modules/gaming/mangohud/default.nix#L8

can confirm it does also work when running with `mangohud glxgears` but prismlaunchers mangohud option is no longer working? Reverting back to 0.7.2 makes it work again so there is still an issue afaik
