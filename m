From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Wed, 15 Jan 2025 10:56:33 +0000
Message-ID: <373930.rc1916353877@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1916353877
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ln -s $out/share/${pname}/cli.js $out/bin/${pname}
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
