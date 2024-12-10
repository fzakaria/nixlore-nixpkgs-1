From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove titanium, titaniumenv, and titanium-alloy
Date: Tue, 10 Dec 2024 04:21:17 +0000
Message-ID: <363755.rc1877279536@nixpkgs.nixlore.dev>
In-Reply-To: <363755.patch.1a541c0feef0@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev> <363755.patch.1a541c0feef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755#discussion_r1877279536
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -87,6 +87,8 @@
>  
>  - `nodePackages.ganache` has been removed, as the package has been deprecated by upstream.
>  
> +- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance.

```suggestion
- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance in Nixpkgs.
```
