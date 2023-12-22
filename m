From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Fri, 22 Dec 2023 21:17:53 +0000
Message-ID: <275484.rc1435350433@nixpkgs.nixlore.dev>
In-Reply-To: <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev> <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#discussion_r1435350433
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -44,6 +44,19 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `mkosi` was updated to v19. Parts of the user interface have changed. Consult the
>    [release notes](https://github.com/systemd/mkosi/releases/tag/v19) for a list of changes.
>  
> +- Now need manually add advertise the availability of HTTP/3 to the Nginx web-server.

```suggestion
- `services.nginx` will no longer advertise HTTP/3 availability automatically. This must now be manually added, preferably to each location block.
```
