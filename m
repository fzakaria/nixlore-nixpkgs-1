From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 11:59:01 +0000
Message-ID: <419487.rc2166541870@nixpkgs.nixlore.dev>
In-Reply-To: <419487.r2957749663@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.r2957749663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166541870
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -30,6 +30,8 @@
>  
>  - Added `rewriteURL` attribute to the nixpkgs `config`, to allow for rewriting the URLs downloaded by `fetchurl`.
>  
> +- [Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/) is now added to NixOS. It can be used to restrict usage time, e.g. for parental control.

This is the nixpkgs release notes, so best not to mention NixOS and ideally would include the package attr:

```suggestion
- `timekpr` ([Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/)) has been added. It can be used to restrict usage time, e.g. for parental control.
```

---

Although, it probably makes sense disregard the above, and **move** the release note to the NixOS manual. I don't think we usually have nixpkgs release notes that only cover new package additions, but a NixOS release note for the new module may be useful.

A NixOS rl-entry could mention the new `services.timekpr` options and include a link to the new `sec-restrict-usage-time` manual section.
