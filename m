From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: drop findutils locate support
Date: Tue, 21 Jan 2025 16:03:05 +0000
Message-ID: <375544.rc1923992947@nixpkgs.nixlore.dev>
In-Reply-To: <375544.patch.4ea0805f4ea4@nixpkgs.nixlore.dev>
References: <375544@nixpkgs.nixlore.dev> <375544.patch.4ea0805f4ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375544#discussion_r1923992947
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -168,6 +168,8 @@
>    to review the new defaults and description of
>    [](#opt-services.nextcloud.poolSettings).
>  
> +- The `services.locate` module no longer support for findutil's `locate` do to its inferior performance compared to `mlocate` and `plocate`. The new default is `mlocate`.

```suggestion
- The `services.locate` module no longer support for findutil's `locate` do to its inferior performance compared to `mlocate` and `plocate`. The new default is `mlocate`. Because the option `service.locate.localuser` only applied when using `locate` it has also been removed.
```
