From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transfer-sh: init
Date: Thu, 25 Jan 2024 15:00:28 +0000
Message-ID: <283660.rc1466503486@nixpkgs.nixlore.dev>
In-Reply-To: <283660.patch.77013c442ec4@nixpkgs.nixlore.dev>
References: <283660@nixpkgs.nixlore.dev> <283660.patch.77013c442ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283660#discussion_r1466503486
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -65,6 +65,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [RustDesk](https://rustdesk.com), a full-featured open source remote control alternative for self-hosting and security with minimal configuration. Alternative to TeamViewer.
>  
> +- [transfer-sh](https://github.com/dutchcoders/transfer.sh), a tool support easy and fast file sharing from the command-line.

found a small grammar nit:

```suggestion
- [transfer-sh](https://github.com/dutchcoders/transfer.sh), a tool that supports easy and fast file sharing from the command-line.
```
