From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsdns: init at 1.2.1
Date: Mon, 07 Apr 2025 00:27:26 +0000
Message-ID: <396558.rc2030319987@nixpkgs.nixlore.dev>
In-Reply-To: <396558.patch.9f085433f6fd@nixpkgs.nixlore.dev>
References: <396558@nixpkgs.nixlore.dev> <396558.patch.9f085433f6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396558#discussion_r2030319987
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  env = {
> +    UNITTEST_CONF = "tests/citest.conf";
> +  };
> +
> +  meta = {
> +    description = "Manage DANE TLSA records in DNS servers";
> +    homepage = "https://www.letsdns.de/";

```suggestion
    homepage = "https://www.letsdns.de/";
    downloadPage = "https://github.com/letsdns/letsdns";
    changelog = "https://github.com/LetsDNS/letsdns/releases/tag/${version}";
```
