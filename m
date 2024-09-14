From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Sat, 14 Sep 2024 08:32:03 +0000
Message-ID: <341253.rc1759696717@nixpkgs.nixlore.dev>
In-Reply-To: <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1759696717
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Yaak is a desktop API client for organizing and executing REST, GraphQL, and gRPC requests.";
> +    homepage = "https://yaak.app/";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ syedahkam ];
> +    mainProgram = "yaak";
> +    platforms = lib.platforms.linux;

Missing `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]`
