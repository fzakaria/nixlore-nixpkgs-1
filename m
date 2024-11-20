From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Wed, 20 Nov 2024 07:57:08 +0000
Message-ID: <341253.rc1849787607@nixpkgs.nixlore.dev>
In-Reply-To: <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1849787607
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      install -Dm444 ${contents}/usr/share/icons/hicolor/$size/apps/yaak-app.png $out/share/icons/hicolor/$size/apps/yaak.png
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Desktop API client for organizing and executing REST, GraphQL, and gRPC requests";
> +    homepage = "https://yaak.app/";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
