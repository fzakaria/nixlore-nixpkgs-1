From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-plus: init at 1.2.4
Date: Sun, 27 Oct 2024 05:08:11 +0000
Message-ID: <351439.rc1817983098@nixpkgs.nixlore.dev>
In-Reply-To: <351439.patch.42a5e01057f3@nixpkgs.nixlore.dev>
References: <351439@nixpkgs.nixlore.dev> <351439.patch.42a5e01057f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351439#discussion_r1817983098
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Warp + Psiphon, an anti censorship utility for Iran";
> +    homepage = "https://github.com/bepass-org/warp-plus";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ paveloom ];
> +    mainProgram = "warp-plus";
> +  };

```suggestion
  meta = {
    description = "Warp + Psiphon, an anti censorship utility for Iran";
    homepage = "https://github.com/bepass-org/warp-plus";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ paveloom ];
    mainProgram = "warp-plus";
  };
```
