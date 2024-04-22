From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Mon, 22 Apr 2024 12:32:17 +0000
Message-ID: <305348.rc1574676994@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573255560@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573255560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1574676994
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> [...]
> -    rev = "1cbdbcf1283499bbb2230a6b0f126eb9b236defd";
> -    sha256 = "1y0rzgmvy8bf9a431garpm2w177s6ajgf79y5ymw4yb0pik57rwb";
> +    rev = "v${version}";
> +    hash = "sha256-Qaf+0iOprq7ILRWNRkBjsniByctRa/lFVqiU5ZInF/Q=";
>    };
>  
> +  # Copy from https://raw.githubusercontent.com/xiph/rnnoise/v${version}/model_version
> +  model_version = "0b50c45";

Note on there… you _can_ put the default model values at the top as, well, defaults.
