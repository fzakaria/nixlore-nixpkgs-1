From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Sun, 16 Nov 2025 19:59:03 +0000
Message-ID: <371458.rc2532196545@nixpkgs.nixlore.dev>
In-Reply-To: <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2532196545
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -124,6 +124,8 @@
>  
>  - [Szurubooru](https://github.com/rr-/szurubooru), an image board engine inspired by services such as Danbooru, dedicated for small and medium communities. Available as [services.szurubooru](#opt-services.szurubooru.enable).
>  
> +- [LubeLogger](https://lubelogger.com/), a vehicle maintenance and fuel mileage tracker. Available as [services.lubelogger](option.html#opt-services.lubelogger).

The release notes are full of non-compliant entries, so it's hard to get right. This is how it should look, following one-sentence-per-line:

```suggestion
- [LubeLogger](https://lubelogger.com/), a vehicle maintenance and fuel mileage tracker.
  Available as [services.lubelogger](option.html#opt-services.lubelogger).
```

But it's not _too_ important as they will be cleaned up by the release managers anyway.
