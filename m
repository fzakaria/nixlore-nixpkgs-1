From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Fri, 23 May 2025 15:39:48 +0000
Message-ID: <409458.rc2104858392@nixpkgs.nixlore.dev>
In-Reply-To: <409458.rc2103116805@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.rc2103116805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2104858392
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      changelog = "https://github.com/wordfence/wordfence-cli/releases";
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [
> +        am-on
> +      ];
> +      platforms = [
> +        "x86_64-linux"
> +      ];

I see, well just leave it as is then.
