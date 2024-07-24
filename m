From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: add headless mode support
Date: Wed, 24 Jul 2024 00:12:01 +0000
Message-ID: <328862.c2246610181@nixpkgs.nixlore.dev>
In-Reply-To: <328862@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862#issuecomment-2246610181
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Leixb Rustdesk will write its own file to user folder so maybe we should create `/home/rustdesk` as well.

`rustdesk-server` is a self-hosted server for rustdesk.

`rustdesk --service` is a way to run rustdesk in systemd that make sure we can access the computer even though the rustdesk desktop app is closed.

I run `nixfmt` as well but It just doesn't work. I don't know why.

Anyway, rustdesk can transfer files from two computers so we should provide a option to allow `rustdesk` to access some files that user want.
