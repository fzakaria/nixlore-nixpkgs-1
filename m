From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: init at 46.3
Date: Sun, 21 Jul 2024 23:55:27 +0000
Message-ID: <318197.rc1685838077@nixpkgs.nixlore.dev>
In-Reply-To: <318197.patch.fd56a80fbeef@nixpkgs.nixlore.dev>
References: <318197@nixpkgs.nixlore.dev> <318197.patch.fd56a80fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318197#discussion_r1685838077
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-rs
> +    gst_all_1.gst-plugins-ugly
> +

```suggestion
```
