From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.29 -> 0.1.30
Date: Mon, 01 Apr 2024 08:01:55 +0000
Message-ID: <300567.rc1546073006@nixpkgs.nixlore.dev>
In-Reply-To: <300567.patch.2d05464bbc4c@nixpkgs.nixlore.dev>
References: <300567@nixpkgs.nixlore.dev> <300567.patch.2d05464bbc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300567#discussion_r1546073006
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -191,9 +184,9 @@ goBuild ((lib.optionalAttrs enableRocm {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/ollama/ollama/releases/tag/v${version}";

What's the reason of this change?
