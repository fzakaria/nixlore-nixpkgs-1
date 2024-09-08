From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:03:15 +0000
Message-ID: <276662.rc1749092749@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749092749
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # TODO: Write a NixOS VM test?
> +  dontCheck = true;
> +
> +  # Fails with: TypeError: don't know how to make test from:
> +  # <blivet.static_data.luks_data.LUKS_Data object at 0x7ffff4a34b90>
> +  dontUseSetuptoolsCheck = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
