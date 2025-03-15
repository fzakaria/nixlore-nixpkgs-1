From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spider: init at 2.33.11
Date: Sat, 15 Mar 2025 00:58:05 +0000
Message-ID: <389981.rc1996472774@nixpkgs.nixlore.dev>
In-Reply-To: <389981.patch.37b7f4020075@nixpkgs.nixlore.dev>
References: <389981@nixpkgs.nixlore.dev> <389981.patch.37b7f4020075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389981#discussion_r1996472774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Web crawler and scraper for Rust";
> +    homepage = "https://github.com/spider-rs/spider";
> +    changelog = "https://github.com/spider-rs/spider/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
```
