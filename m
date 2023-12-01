From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.8
Date: Fri, 01 Dec 2023 16:19:39 +0000
Message-ID: <270020.rc1412321825@nixpkgs.nixlore.dev>
In-Reply-To: <270020.patch.b7c363b20dbc@nixpkgs.nixlore.dev>
References: <270020@nixpkgs.nixlore.dev> <270020.patch.b7c363b20dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270020#discussion_r1412321825
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
> +    homepage = "https://github.com/vinegarhq/vinegar";
> +    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
> +    mainProgram = "vinegar";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Only;
    platforms = [ "x86_64-linux" "i686-linux" ];
```

Since it looks like this only supports x86 linux platforms, could you add that to the meta?
