From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vaultwarden: systemd hardening breaks sendmail integration
Date: Sun, 23 Feb 2025 18:25:50 +0000
Message-ID: <384535.c2677038626@nixpkgs.nixlore.dev>
In-Reply-To: <384535@nixpkgs.nixlore.dev>
References: <384535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384535#issuecomment-2677038626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, from the linked issues it seems like a problem common to other mailers too.

Anything that uses setuid sendmail. Many use them but I have one setup where the mails are forwarded to a relay server which works better.

> Can you recommend any other sendmail-compatible lightweight mail relayer? I just want to keep my SMTP credentials in one place and not put them in each service.

nope
