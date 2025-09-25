From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Thu, 25 Sep 2025 13:23:27 +0000
Message-ID: <384975.rc2379077327@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2379077327
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      libuuid
> +      libX11
> +      fftw
> +      fftwFloat
> +      hwloc

```suggestion
      hwloc
      python3
```
`$out/bin/starpu_fxt_number_events_to_names.py` is a Python script, this ensures it is runnable regardless of a system Python installation.
