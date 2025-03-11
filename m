From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazing-marvin: init at 1.66.2
Date: Tue, 11 Mar 2025 06:44:36 +0000
Message-ID: <388330.rc1988508257@nixpkgs.nixlore.dev>
In-Reply-To: <388330.patch.4352a05bb32e@nixpkgs.nixlore.dev>
References: <388330@nixpkgs.nixlore.dev> <388330.patch.4352a05bb32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388330#discussion_r1988508257
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazing-marvin/package.nix b/pkgs/by-name/am/amazing-marvin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "Desktop client for Amazing Marvin";
> +    mainProgram = "amazing-marvin";
> +    homepage = "https://amazingmarvin.com/";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ otisdog8 ];
> +  };

```suggestion
  meta = {
    description = "Desktop client for Amazing Marvin";
    homepage = "https://amazingmarvin.com/";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ otisdog8 ];
    mainProgram = "amazing-marvin";
    platforms = [ "x86_64-linux" ];
  };
```

- #208242
