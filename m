From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Wed, 31 Jan 2024 13:27:24 +0000
Message-ID: <285241.rc1472822096@nixpkgs.nixlore.dev>
In-Reply-To: <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1472822096
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  buildInputs = [
> +    dbus
> +    glib
> +    sqlite
> +  ] ++ (with gst_all_1; [
> +    gst-plugins-bad
> +    gst-plugins-base
> +    gst-plugins-good

```suggestion
    gst-plugins-good
    gst-plugins-ugly
    gst-libav
```

For more decoders.
