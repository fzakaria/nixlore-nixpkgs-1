From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mitmproxy: 11.1.3 -> 12.0.0
Date: Wed, 30 Apr 2025 15:48:03 +0000
Message-ID: <403044.rc2068967014@nixpkgs.nixlore.dev>
In-Reply-To: <403044.patch.fbe75a462977@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev> <403044.patch.fbe75a462977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044#discussion_r2068967014
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
> @@ -11,21 +11,21 @@
> [...]
> -  version = "0.11.5";
> +  version = "0.12.3";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "mitmproxy";
>      repo = "mitmproxy_rs";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
