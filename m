From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-broker: 36 -> 37
Date: Sat, 21 Jun 2025 11:58:59 +0000
Message-ID: <417365.c2993543768@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365#issuecomment-2993543768
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a PR cooking to disallow (by default) to switch generations if certain derivations changed, like dbus, since we can't restart them.

I remember we already disallow restarting dbus in switch? Or something else
