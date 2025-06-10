From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/getaddrinfo: init
Date: Tue, 10 Jun 2025 14:47:35 +0000
Message-ID: <413986.rc2138100901@nixpkgs.nixlore.dev>
In-Reply-To: <413986.patch.f1eed27d396a@nixpkgs.nixlore.dev>
References: <413986@nixpkgs.nixlore.dev> <413986.patch.f1eed27d396a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413986#discussion_r2138100901
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -17,6 +17,8 @@
>  
>  - [FileBrowser](https://filebrowser.org/), a web application for managing and sharing files. Available as [services.filebrowser](#opt-services.filebrowser.enable).
>  
> +- Options under [networking.getaddrinfo](#opt-networking.getaddrinfo.enable) are now allowed to declaratively configure the behavior of `getaddrinfo` through `gai.conf`.

```suggestion
- Options under [networking.getaddrinfo](#opt-networking.getaddrinfo.enable) are now allowed to declaratively configure address selection in dual-stack networks through `getaddrinfo`.
```

nit: maybe this could provide a bit more context? `gai.conf` looks like an implementation detail which might not be too interesting to users of the module system.
