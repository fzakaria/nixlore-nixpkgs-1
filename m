From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ember-language-server: init at 2.30.5
Date: Sat, 15 Feb 2025 23:40:46 +0000
Message-ID: <382209.rc1957210069@nixpkgs.nixlore.dev>
In-Reply-To: <382209.patch.4ef70a51cc90@nixpkgs.nixlore.dev>
References: <382209@nixpkgs.nixlore.dev> <382209.patch.4ef70a51cc90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382209#discussion_r1957210069
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/ember-language-server/package.nix b/pkgs/by-name/em/ember-language-server/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postInstall = ''
> +    ln -s $out/bin/@ember-tooling/ember-language-server $out/bin/ember-language-server
> +  '';
> +
> +  meta = {
> +    description = "Language Server Protocol implementation for Ember.js projects";
> +    homepage = "https://github.com/ember-tooling/ember-language-server";
> +    changelog = "https://github.com/ember-tooling/ember-language-server/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/ember-tooling/ember-language-server/blob/v${version}/CHANGELOG.md";
```
