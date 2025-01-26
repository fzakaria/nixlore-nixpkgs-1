From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-chat-exporter: 0.10.0 -> 0.10.5
Date: Sun, 26 Jan 2025 21:40:31 +0000
Message-ID: <351094.rc1929877899@nixpkgs.nixlore.dev>
In-Reply-To: <351094.rc1923050767@nixpkgs.nixlore.dev>
References: <351094@nixpkgs.nixlore.dev> <351094.rc1923050767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351094#discussion_r1929877899
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
> @@ -5,14 +5,14 @@
> [...]
>      owner = "KnugiHK";
>      repo = "Whatsapp-Chat-Exporter";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-W66qEQa7jlgd8v6dsIVAz6gmWsYr3SMqyhF2KIwC6hI=";
> +    hash = "sha256-TPXQaWnUy+blTS+Tz84K6cxJu4+dLbT2Dl9SKqlhDHY=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [

Hey @EstebanMacanek Good catch; also thank you very much for your PR in #376761.
Indeed, `vobject` has been added as a dependency in https://github.com/KnugiHK/WhatsApp-Chat-Exporter/pull/106.
