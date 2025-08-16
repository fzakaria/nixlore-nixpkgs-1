From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] void-editor: init at 1.9.30001
Date: Sat, 16 Aug 2025 00:31:16 +0000
Message-ID: <398996.rc2280067348@nixpkgs.nixlore.dev>
In-Reply-To: <398996.patch.781687563b1d@nixpkgs.nixlore.dev>
References: <398996@nixpkgs.nixlore.dev> <398996.patch.781687563b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398996#discussion_r2280067348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/void-editor/package.nix b/pkgs/by-name/vo/void-editor/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  tests = nixosTests.vscodium;
> +
> +  updateScript = ./update-void-editor.sh;
> +
> +  meta = with lib; {
> +    description = ''
> +      Void is the open-source Cursor alternative.
> +    '';

```suggestion
  meta = {
    description = "Open-source Cursor alternative";
```
with lib; is outdate
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
