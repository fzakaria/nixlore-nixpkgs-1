From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 20 Mar 2025 09:19:19 +0000
Message-ID: <388953.rc2005140323@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498124@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2005140323
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
> @@ -102,6 +109,9 @@ import ../../make-test-python.nix (
>                HTTP
>                TLS
>              ];
> +            firewall.allowedUDPPorts = with port; [
> +              TLS

@SuperSandro2000 ping
