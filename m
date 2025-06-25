From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 17:14:36 +0000
Message-ID: <419487.rc2167229831@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2167229831
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -50,6 +50,8 @@
>  
>  - [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
>  
> +- `timekpr` ([Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/)), a time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself. Available as [services.timekpr.enable](options.html#opt-services.timekpr.enable).

Sorry for being unclear before. Includeding the package attr is more relevant for nixpkgs release notes, which aren't needed in this case. I don't think it's needed here in the NixOS release notes.

Also, we can simplify the option link. Usually we use an empty link text, so it is generated automatically:

```suggestion
- [Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/), a time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself. Available as [](#opt-services.timekpr.enable).
```

Or if you explicitly want to omit `.enable` you can do:

```suggestion
- [Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/), a time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself. Available as [services.timekpr](#opt-services.timekpr.enable).
```
