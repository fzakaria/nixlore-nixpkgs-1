From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Thu, 18 Apr 2024 19:05:18 +0000
Message-ID: <303429.rc1571239228@nixpkgs.nixlore.dev>
In-Reply-To: <303429.rc1570362925@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.rc1570362925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1571239228
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -1,98 +1,137 @@
> [...]
>  {
>    imports = [
> -    (mkRemovedOptionModule [ "services" "aria2" "rpcSecret" ] "Use services.aria2.rpcSecretFile instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "rpcSecret" ] "Use services.aria2.rpcSecretFile instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "extraArguments" ] "Use services.aria2.settings instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "downloadDir" ] "Use services.aria2.settings.dir instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "listenPortRange" ] "Use services.aria2.settings.listen-port instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "rpcListenPort" ] "Use services.aria2.settings.rpc-listen-port instead")

agreed
