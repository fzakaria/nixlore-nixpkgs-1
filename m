From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teamspeak_client: add ts3Plugins support, ts3-crosstalk: init at 1.6.3.111601-unstable-2024-04-22
Date: Sun, 26 Oct 2025 15:01:31 +0000
Message-ID: <305852.c3448610839@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852#issuecomment-3448610839
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to pick this up if you'd like.

Plugins are just plain .so files, so they can be packaged like any other package. Preferably from source of course but if that's not a feasible option we can of course patchelf too.
