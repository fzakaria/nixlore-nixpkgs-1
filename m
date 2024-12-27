From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meson-python: honor mesonFlagsArray
Date: Fri, 27 Dec 2024 03:43:37 +0000
Message-ID: <368479.c2563282348@nixpkgs.nixlore.dev>
In-Reply-To: <368479@nixpkgs.nixlore.dev>
References: <368479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368479#issuecomment-2563282348
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for reference here's how our meson setup-hook itself works with these flags: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/me/meson/setup-hook.sh#L29>
