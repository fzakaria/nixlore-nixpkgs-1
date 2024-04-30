From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Tue, 30 Apr 2024 06:08:24 +0000
Message-ID: <307731.c2084450712@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2084450712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I fully support the temporary reversal of this change. However, unstable users who rely on automatic updates and remote updates may be a little unlucky 😋
> 
> Hi, it's me, unlucky 😅 Activating a new NixOS profile (via `deploy-rs`) freezes after stopping `dbus-broker.service` and I eventually get dropped into a blank terminal.

Did you encounter the same issue while the first switch (from dbus to dbus-broker) happened, too? Do you encounter it today, when switching from dbus to dbus-broker?
