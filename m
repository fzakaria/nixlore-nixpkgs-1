From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 01:06:35 +0000
Message-ID: <345940.rc1785501521@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1785501521
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -163,6 +163,8 @@
>  
>  - [Veilid](https://veilid.com), a headless server that enables privacy-focused data sharing and messaging on a peer-to-peer network. Available as [services.veilid](#opt-services.veilid.enable).
>  
> +- [Authentik](https://github.com/goauthentik/authentik), a self-hosted identity provider. Available as [services.authentik](#opt-services.authentik.enable).

```suggestion
- [authentik](https://github.com/goauthentik/authentik), a self-hosted identity provider. Available as [services.authentik](#opt-services.authentik.enable).
```
