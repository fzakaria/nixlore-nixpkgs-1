From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrastructure-agent: init at 1.57.2
Date: Thu, 24 Oct 2024 22:48:31 +0000
Message-ID: <350792.rc1815785240@nixpkgs.nixlore.dev>
In-Reply-To: <350792.rc1815571403@nixpkgs.nixlore.dev>
References: <350792@nixpkgs.nixlore.dev> <350792.rc1815571403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350792#discussion_r1815785240
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrastructure-agent/package.nix b/pkgs/by-name/in/infrastructure-agent/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  subPackages = [
> +    "cmd/newrelic-infra"
> +    "cmd/newrelic-infra-ctl"
> +    "cmd/newrelic-infra-service"
> +  ];
> +
> +  meta = with lib; {

Thanks! Done for the `meta` attrset, but still using it for `maintainers` as more could be added to the list. Let me know if it's good practice to still not use it e.g. when the lists have few items.
