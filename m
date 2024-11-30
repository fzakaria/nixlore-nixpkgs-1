From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strawberry: 1.1.3 -> 1.2.2
Date: Sat, 30 Nov 2024 01:27:48 +0000
Message-ID: <358024.rc1864034085@nixpkgs.nixlore.dev>
In-Reply-To: <358024.patch.e3a9c19e8666@nixpkgs.nixlore.dev>
References: <358024@nixpkgs.nixlore.dev> <358024.patch.e3a9c19e8666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358024#discussion_r1864034085
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -27,6 +27,10 @@
>  
>  - `buildGoPackage` has been removed. Use `buildGoModule` instead. See the [Go section in the nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-language-go) for details.
>  
> +- strawberry has been updated to 1.2, which drops support for VLC backend and Qt 5.
> +  The `strawberry-qt5` package has been removed. Use `strawberry-qt6` instead. Options `withGstreamer` and `withVlc`
> +  have been removed, GStreamer is now the default.

```suggestion
- `strawberry` has been updated to 1.2, which drops support for the VLC backend and Qt 5. The `strawberry-qt5` package and `withGstreamer`/`withVlc` override options have been removed due to this. 
```
