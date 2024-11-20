From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 16:18:06 +0000
Message-ID: <353651.rc1850614661@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850614661
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +            default = null;
> +            description = ''
> +              Address (IPv4 or IPv6) to listen on for connections by the reverse proxy/tls terminator.
> +              If set to `null`, conduwuit will listen on IPv4 and IPv6 localhost.
> +              Must be `null` if `unix_socket_path` is set.
> +
> +              To listen on multiple addresses, specify a list. For example:
> +              `[ "127.0.0.1" "::1" ]`

Same here, need to be comma delimited
