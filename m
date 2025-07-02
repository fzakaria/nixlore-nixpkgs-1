From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.*: replace version checks
Date: Wed, 02 Jul 2025 21:30:03 +0000
Message-ID: <421842.c3029376580@nixpkgs.nixlore.dev>
In-Reply-To: <421842@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842#issuecomment-3029376580
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, but it's so that the plugin can access the actual dbus, instead of itself. Because a new scope has been created, if it were to import `dbus` normally, it would get `pkgs.nushellPlugins.dbus` instead of `pkgs.dbus`, due to the name conflict.
