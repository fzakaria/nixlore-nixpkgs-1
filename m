From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Fri, 21 Jun 2024 20:17:43 +0000
Message-ID: <321591.c2183395914@nixpkgs.nixlore.dev>
In-Reply-To: <321591@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#issuecomment-2183395914
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look as well @LeSuisse, changes are mostly same as amaxine's PR

I removed [manual addition](https://github.com/NixOS/nixpkgs/compare/b3e54964bee0f0c87ad1e57558de2d1fbb3147b5..9d41fe6fcc4df838a56b1cfb2512b65e5e655958) of `gnome-keyring.so` so to go with `security.pam.services.gdm-fingerprint.enableGnomeKeyring = true;`
