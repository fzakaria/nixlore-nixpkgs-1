From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:51:23 +0000
Message-ID: <383282.rc1965610280@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965610280
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
> @@ -95,10 +140,29 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          catester.succeed("curl https://caclient/ | grep \"Welcome to nginx!\"")
>  
>          caclientcaddy.wait_for_unit("caddy.service")
> -
>          # It's hard to know when caddy has finished the ACME
>          # dance with step-ca, so we keep trying to curl
>          # until succeess.

My fault, sorry:

```suggestion
        # until success.
```
