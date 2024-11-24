From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.4.3 -> 3.1.0
Date: Sun, 24 Nov 2024 15:07:50 +0000
Message-ID: <357991.rc1855471503@nixpkgs.nixlore.dev>
In-Reply-To: <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
References: <357991@nixpkgs.nixlore.dev> <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357991#discussion_r1855471503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -22,6 +22,9 @@
> 
> +- `binwalk` was updated to v3.1.0, which has been rewritten in rust. The python module is no longer available.
> +  See the release notes of [v3.1.0](https://github.com/ReFirmLabs/binwalk/releases/tag/v3.1.0) for more information.

```suggestion
- `binwalk` was updated to 3.1.0, which has been rewritten in rust. The python module is no longer available.
  See the release notes of [3.1.0](https://github.com/ReFirmLabs/binwalk/releases/tag/v3.1.0) for more information.
```
