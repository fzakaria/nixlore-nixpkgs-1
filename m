From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.29 -> 0.1.30
Date: Mon, 01 Apr 2024 21:44:02 +0000
Message-ID: <300567.rc1546881240@nixpkgs.nixlore.dev>
In-Reply-To: <300567.rc1546073006@nixpkgs.nixlore.dev>
References: <300567@nixpkgs.nixlore.dev> <300567.rc1546073006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300567#discussion_r1546881240
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -191,9 +184,9 @@ goBuild ((lib.optionalAttrs enableRocm {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/ollama/ollama/releases/tag/v${version}";

No good reason, I just moved `changelog` down because I prefer `description` to be at the top of `meta`.
