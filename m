From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildir-rank-addr: init at 1.4.1
Date: Mon, 10 Feb 2025 09:40:55 +0000
Message-ID: <364888.rc1948724205@nixpkgs.nixlore.dev>
In-Reply-To: <364888.patch.a88eedeec72e@nixpkgs.nixlore.dev>
References: <364888@nixpkgs.nixlore.dev> <364888.patch.a88eedeec72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364888#discussion_r1948724205
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-Mqx938j8LwM+bDnrK3V46FFy86JbVoh9Zxr/CA/egk8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generate a ranked addressbook from a maildir folder";
> +    homepage = "https://github.com/ferdinandyb/maildir-rank-addr";

```suggestion
    homepage = "https://github.com/ferdinandyb/maildir-rank-addr";
    changelog = "https://github.com/ferdinandyb/maildir-rank-addr/blob/v${version}/CHANGELOG.md";
```
