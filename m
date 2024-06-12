From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where_is_my_sddm theme not being used despite being set.
Date: Wed, 12 Jun 2024 01:09:43 +0000
Message-ID: <319181.c2161873652@nixpkgs.nixlore.dev>
In-Reply-To: <319181@nixpkgs.nixlore.dev>
References: <319181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319181#issuecomment-2161873652
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/ElrohirGT/ConfigurationFiles/blob/8b061bcc34c5f0b87de9ce5e5591c241206eafbc/hosts/default/configuration.nix#L57-L68

you forgot about `_qt5` suffix, the name theme for qt5 is `where_is_my_sddm_theme_qt5`.

https://github.com/stepanzubkov/where-is-my-sddm-theme/blob/bdde61b875bcf7321d00b38049cb564250cb0a8c/install_qt5.sh#L7
