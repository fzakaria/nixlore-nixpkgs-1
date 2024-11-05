From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.files-to-prompt: init at 0.4
Date: Tue, 05 Nov 2024 18:02:15 +0000
Message-ID: <349767.rc1829795616@nixpkgs.nixlore.dev>
In-Reply-To: <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
References: <349767@nixpkgs.nixlore.dev> <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349767#discussion_r1829795616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14497,6 +14497,8 @@ with pkgs;
>  
>    filecheck = with python3Packages; toPythonApplication filecheck;
>  
> +  files-to-prompt = with python3Packages; toPythonApplication files-to-prompt;

This can also be done in pkgs/by-name. For that matter I think the entire package can go there, it doesn't really look like a library.
