From: "shishkin" <shishkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vaultwarden: systemd hardening breaks sendmail integration
Date: Sun, 23 Feb 2025 18:11:00 +0000
Message-ID: <384535.c2677017252@nixpkgs.nixlore.dev>
In-Reply-To: <384535@nixpkgs.nixlore.dev>
References: <384535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384535#issuecomment-2677017252
X-GitHub-Login: shishkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be so much easier if nullmailer would just have a local daemon that accepts the mails and wouldn't be using setuid bit at all.....

Well, from the linked issues it seems like a problem common to other mailers too.

Can you recommend any other sendmail-compatible lightweight mail relayer? I just want to keep my SMTP credentials in one place and not put them in each service.
