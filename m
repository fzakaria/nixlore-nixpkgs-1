From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Fri, 20 Sep 2024 07:57:13 +0000
Message-ID: <343001.rc1768163002@nixpkgs.nixlore.dev>
In-Reply-To: <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1768163002
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    changelog = "https://github.com/gojue/ecapture/releases/tag/v${version}";
> +    homepage = "https://ecapture.cc";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];

missing `mainProgram`
