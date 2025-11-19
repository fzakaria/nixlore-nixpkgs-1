From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Wed, 19 Nov 2025 05:23:05 +0000
Message-ID: <371458.rc2540583570@nixpkgs.nixlore.dev>
In-Reply-To: <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2540583570
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -124,6 +124,9 @@
>  
>  - [Szurubooru](https://github.com/rr-/szurubooru), an image board engine inspired by services such as Danbooru, dedicated for small and medium communities. Available as [services.szurubooru](#opt-services.szurubooru.enable).
>  
> +- [LubeLogger](https://lubelogger.com/), a vehicle maintenance and fuel mileage tracker.
> +  Available as [services.lubelogger](option.html#opt-services.lubelogger).

1. We normally link to an anchor on the same page.
2. We need to link to a specific option, typically `enable`,\* otherwise this is a broken link

\*which is why we need to also specify the link text, otherwise `[](#opt-services.lubelogger)` would be enough.


```suggestion
  Available as [services.lubelogger](#opt-services.lubelogger.enable).
```

> [!Tip]
> You can test the docs locally by running
> ```
> nix-shell doc --run devmode
> ```
> and
> ```
> nix-shell nixos/doc --run devmode
> ```
