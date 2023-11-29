From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:29:32 +0000
Message-ID: <270967.rc1409559153@nixpkgs.nixlore.dev>
In-Reply-To: <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409559153
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -442,120 +714,491 @@
> [...]
> +
> +- A new option was added to the virtualisation module that enables specifying
> +  explicitly named network interfaces in QEMU VMs. The existing
> +  `virtualisation.vlans` is still supported for cases where the name of the
> +  network interface is irrelevant.
> +
> +- `services.outline` can be configured to use local filesystem storage now.
> +  Previously ony S3 storage was possible. This may be set using

```suggestion
  Previously only S3 storage was possible. This may be set using
```
