From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: add `configFile` option
Date: Tue, 22 Apr 2025 20:58:52 +0000
Message-ID: <388216.rc2054863345@nixpkgs.nixlore.dev>
In-Reply-To: <388216.patch.193b664faf2b@nixpkgs.nixlore.dev>
References: <388216@nixpkgs.nixlore.dev> <388216.patch.193b664faf2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388216#discussion_r2054863345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
> @@ -210,17 +210,21 @@ import ./make-test-python.nix (
> [...]
> -              inbounds = [
> -                vmessInbound
> -              ];
> -              outbounds = [
> -                {
> -                  type = "direct";
> -                  tag = "outbound:direct";
> +            configFile = toString (

Can we test both cases?
