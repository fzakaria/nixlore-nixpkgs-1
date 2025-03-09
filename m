From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpfilter: init at 0.2.1
Date: Sun, 09 Mar 2025 03:52:45 +0000
Message-ID: <388342.rc1986210871@nixpkgs.nixlore.dev>
In-Reply-To: <388342.patch.1134f5c92be0@nixpkgs.nixlore.dev>
References: <388342@nixpkgs.nixlore.dev> <388342.patch.1134f5c92be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388342#discussion_r1986210871
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    substituteInPlace $lib/lib/pkgconfig/bpfilter.pc --replace-fail \''${prefix}/ ""
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "BPF-based packet filtering framework";
> +    homepage = "https://github.com/facebook/bpfilter";

```suggestion
    homepage = "https://github.com/facebook/bpfilter";
    changelog = "https://github.com/facebook/bpfilter/releases/tag/v${finalAttrs.version}";
```
