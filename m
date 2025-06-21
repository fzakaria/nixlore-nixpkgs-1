From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-broker: 36 -> 37
Date: Sat, 21 Jun 2025 13:22:11 +0000
Message-ID: <417365.c2993582233@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365#issuecomment-2993582233
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disallow restarting dbus, but the aliases are not taken into consideration in s-t-c, which was what was causing the issues when switching the implementation. Maybe it's also affecting dbus-broker upgrades?
