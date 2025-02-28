From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertag: drop package
Date: Fri, 28 Feb 2025 20:27:55 +0000
Message-ID: <385889.rc1975975380@nixpkgs.nixlore.dev>
In-Reply-To: <385889.r2651715325@nixpkgs.nixlore.dev>
References: <385889@nixpkgs.nixlore.dev> <385889.r2651715325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385889#discussion_r1975975380
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -314,6 +314,8 @@
>  
>  - `sm64ex-coop` has been removed as it was archived upstream. Consider migrating to `sm64coopdx`.
>  
> +- `supertag` supertag has been removed as it was abandoned upstream and fails to build.

```suggestion
- `supertag` has been removed as it was abandoned upstream and fails to build.
```
