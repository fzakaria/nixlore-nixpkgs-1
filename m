From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-broker: 36 -> 37
Date: Sat, 21 Jun 2025 14:09:33 +0000
Message-ID: <417365.c2993601890@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365#issuecomment-2993601890
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not restarting, it's reloading, and the new ExecReload invocation doesn't work for the old dbus-broker, so it times out.
