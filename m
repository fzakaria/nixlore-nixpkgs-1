From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Mon, 01 Jan 2024 18:11:11 +0000
Message-ID: <271030.rc1439067138@nixpkgs.nixlore.dev>
In-Reply-To: <271030.rc1438976257@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.rc1438976257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1439067138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixseparatedebuginfod.nix b/nixos/tests/nixseparatedebuginfod.nix
> @@ -0,0 +1,80 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }:
> +let
> +  secret-key = "key-name:/COlMSRbehSh6YSruJWjL+R0JXQUKuPEn96fIb+pLokEJUjcK/2Gv8Ai96D7JGay5gDeUTx5wdpPgNvum9YtwA==";

We have some in https://github.com/NixOS/nixpkgs/blob/8f3c9dec12d8eafaa09de23e7f737d95eaf640ff/nixos/tests/harmonia.nix we could share but whatever. Those are easy to generate and don't expire.
