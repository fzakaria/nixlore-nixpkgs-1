From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt: init at 1.34
Date: Tue, 02 Jul 2024 15:29:28 +0000
Message-ID: <322846.rc1662752582@nixpkgs.nixlore.dev>
In-Reply-To: <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
References: <322846@nixpkgs.nixlore.dev> <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322846#discussion_r1662752582
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  meta = {
> +    description = "Very small, very simple, yet very secure encryption tool, written in Go";
> +    homepage = "https://github.com/Picocrypt/Picocrypt";
> +    changelog = "https://github.com/Picocrypt/Picocrypt/blob/main/Changelog.md";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ryand56 ];
> +    mainProgram = "picocrypt-gui";
> +    platforms = [ "x86_64-linux" ];

```suggestion
```

(Why are there always things I don't see)

Just let it build. It cannot harm you.
