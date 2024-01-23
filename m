From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Tue, 23 Jan 2024 13:16:02 +0000
Message-ID: <281001.c1906039202@nixpkgs.nixlore.dev>
In-Reply-To: <281001@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#issuecomment-1906039202
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IF everything can be configured via structured settings, why do we not remove the extraConfig (but with a proper mkRemovedOptionModule error)? Then nixos-simple-mailserver can just adjust to use the structured settings.

That's because we didn't go through the deprecation schedule on this.

At this point, either we implement this compatibility layer or a form of it, or we have to revert the original PR and introduce deprecation first then pull out the `extraConfig` string API.

I am not a Dovecot2 expert, so I am unable to do calls here on what to do. If anyone can advise and carry their decision, I will be glad to follow through.
