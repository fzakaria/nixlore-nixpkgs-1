From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:30:10 +0000
Message-ID: <398587.rc2347244656@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347244656
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
> @@ -0,0 +1,202 @@
> [...]
> +            "iptables"
> +          ];
> +          description = ''
> +            The firewall backend implementation. This applies to all firewalld
> +            primitives. The only exception is direct and passthrough rules which
> +            always use the traditional iptables, ip6tables, and ebtables backends.
> +
> +            Note: The iptables backend is deprecated. It will be removed in a future release.

Tip: if you want a "proper" note admonition, you can use:

```markdown
::: {.note}

Text here

:::
```

See https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions


---

I wonder if this specific call out should be a "warning" or "caution"?
