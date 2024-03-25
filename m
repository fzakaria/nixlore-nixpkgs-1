From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: init at 3.5.0.0
Date: Mon, 25 Mar 2024 20:56:07 +0000
Message-ID: <287104.rc1538229927@nixpkgs.nixlore.dev>
In-Reply-To: <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
References: <287104@nixpkgs.nixlore.dev> <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287104#discussion_r1538229927
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biglybt/package.nix b/pkgs/by-name/bi/biglybt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    ln -s $out/share/biglybt/biglybt $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript.command = [ ./update.sh ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
