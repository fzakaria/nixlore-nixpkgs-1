From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Mon, 01 Jan 2024 12:40:10 +0000
Message-ID: <271030.rc1439020883@nixpkgs.nixlore.dev>
In-Reply-To: <271030.rc1438976257@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.rc1438976257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1439020883
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixseparatedebuginfod.nix b/nixos/tests/nixseparatedebuginfod.nix
> @@ -0,0 +1,80 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }:
> +let
> +  secret-key = "key-name:/COlMSRbehSh6YSruJWjL+R0JXQUKuPEn96fIb+pLokEJUjcK/2Gv8Ai96D7JGay5gDeUTx5wdpPgNvum9YtwA==";

I could only find snake oil x509 certs. For just two strings, that have no expiration date, the current state does not seem to bad.
