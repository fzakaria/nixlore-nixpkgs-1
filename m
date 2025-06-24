From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:23:55 +0000
Message-ID: <419493.c3000158989@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000158989
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean to ask if `systemctl --user import-environment || dbus<long-cmd>` is more appropriate than my current proposal? Then yes. Otherwise, I don't follow.

That's what I was getting at.

> > Or is that only an issue with systems that don't use systemd, even with dbus-update-activation-environment?
>
> I don't follow. Do you mind expanding on that?

Can the issue where dbus-update-activation-environment fails because D-Bus hasn't started yet, that caused your upstream change to be reverted, happen on systems that use systemd, or just ones that don't?
