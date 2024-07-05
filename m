From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: init at 0.2
Date: Fri, 05 Jul 2024 12:10:17 +0000
Message-ID: <324795.rc1666731724@nixpkgs.nixlore.dev>
In-Reply-To: <324795.patch.310919e07110@nixpkgs.nixlore.dev>
References: <324795@nixpkgs.nixlore.dev> <324795.patch.310919e07110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324795#discussion_r1666731724
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "TUI hexeditor in Rust with colored bytes.";
> +    homepage = "https://github.com/faelian/hextazy";
> +    changelog = "https://github.com/faelian/hextazy/releases/tag/v${version}";
> +    # No license yet
> +    # See issue : https://github.com/Faelian/Hextazy/issues/1
> +    #license = licenses.;
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
