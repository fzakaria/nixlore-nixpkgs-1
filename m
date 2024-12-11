From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Wed, 11 Dec 2024 09:19:57 +0000
Message-ID: <357503.c2535278377@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2535278377
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last change as I just realized the desktop name does not match the app id that Ente Auth uses for its XDG surface, thus failing to assign the taskbar icon when the app is running. I assume this has something to do with how `buildFlutterApplication` works and is also the reason the data directory has the same name as before (which is a good thing imho).
