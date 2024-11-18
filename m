From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Mon, 18 Nov 2024 13:31:13 +0000
Message-ID: <349478.rc1846588408@nixpkgs.nixlore.dev>
In-Reply-To: <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1846588408
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -20,6 +20,8 @@
> 
> +- `buildGoPackage` has been removed. Use `buildGoModule` instead. See the Go section in the nixpkgs manual for details.

```suggestion
- `buildGoPackage` has been removed. Use `buildGoModule` instead. See the [Go section in the Nixpkgs manual](TODO) for details.
```

I guess we should link to this directly rather than vaguely referring to some "Go section"?
