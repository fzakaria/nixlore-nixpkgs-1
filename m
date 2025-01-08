From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 20:09:39 +0000
Message-ID: <372170.rc1907788943@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907788943
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +  exampleEval = lib.evalModules {
> +    modules = [
> +      {
> +        options.services = mkOption {
> +          type = types.attrsOf (
> +            types.submoduleWith {
> +              class = "service";

Noob question: what does `class` do?
