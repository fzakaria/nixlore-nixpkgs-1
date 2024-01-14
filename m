From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mitmproxy-rs: fix platforms; python3Packages.mitmproxy-wireguard: drop
Date: Sun, 14 Jan 2024 19:34:52 +0000
Message-ID: <265841.rc1451790797@nixpkgs.nixlore.dev>
In-Reply-To: <265841.patch.104962081f5e@nixpkgs.nixlore.dev>
References: <265841@nixpkgs.nixlore.dev> <265841.patch.104962081f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265841#discussion_r1451790797
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -270,6 +270,7 @@ mapAliases ({
>    mir_eval = mir-eval; # added 2024-01-07
>    mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
>    mistune_2_0 = mistune; # added 2022-08-12
> +  mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy_rs"; # added 2023-11-06

```suggestion
  mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-rs"; # added 2023-11-06
```

As is called in nixpkgs.
