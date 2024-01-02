From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilternet: init at 0.5.6
Date: Tue, 02 Jan 2024 14:01:09 +0000
Message-ID: <276460.rc1439475677@nixpkgs.nixlore.dev>
In-Reply-To: <276460@nixpkgs.nixlore.dev>
References: <276460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276460#discussion_r1439475677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepfilternet-ladspa/package.nix b/pkgs/by-name/de/deepfilternet-ladspa/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Noise supression using deep filtering (LADSPA plugin)";
> +    homepage = "https://github.com/Rikorose/DeepFilterNet";
> +    license = with lib.licenses; [ mit asl20 ];
> +    maintainers = with lib.maintainers; [ ralismark ];
> +    platforms = lib.platforms.all;

```suggestion
```
buildRustPackage defaults to unix
