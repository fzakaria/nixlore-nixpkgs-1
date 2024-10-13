From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Sun, 13 Oct 2024 12:08:30 +0000
Message-ID: <346285.rc1798290184@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798290184
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoHash = "sha256-R8vFghyenRS1E8B9FyqmAIEBQhJkV3SCHCNlm80UaZs=";
> +
> +  # Needed for rustc/cargo < 1.80
> +  # std::mem::size_of
> +  patches = [ ./client_get_mem_size_of.patch ];
> +
> +  meta = {
> +    description = "Fast file transfer over high-latency connections via UDP";

```suggestion
    description = "Client/server for fast file transfer over high-latency connections via UDP";
```
