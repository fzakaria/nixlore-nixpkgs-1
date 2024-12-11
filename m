From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 11 Dec 2024 14:45:10 +0000
Message-ID: <361461.rc1880336356@nixpkgs.nixlore.dev>
In-Reply-To: <361461.patch.ea200a2e4ffb@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.patch.ea200a2e4ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1880336356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -6,6 +6,8 @@
>  
>  - The default PHP version has been updated to 8.3.
>  
> +- `bcachefs` is now enabled in the installation media with a suitable kernel.

```suggestion
- `bcachefs` is now enabled in the installation media with the latest kernel available.
```
