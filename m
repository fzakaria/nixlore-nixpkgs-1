From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebpf-exporter: init at 2.4.2 and add module
Date: Fri, 18 Apr 2025 10:35:46 +0000
Message-ID: <301253.rc2050468768@nixpkgs.nixlore.dev>
In-Reply-To: <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
References: <301253@nixpkgs.nixlore.dev> <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301253#discussion_r2050468768
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "2.4.2";
> +  rev = "v${version}";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "cloudflare";
> +    repo = "ebpf_exporter";
> +    sha256 = "sha256-gXzaMx9Z6LzrlDaQnagQIi183uKhJvdYiolYb8P+MIs=";

```suggestion
    hash = "sha256-gXzaMx9Z6LzrlDaQnagQIi183uKhJvdYiolYb8P+MIs=";
```
