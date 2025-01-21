From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: Fix Qt support
Date: Tue, 21 Jan 2025 12:29:21 +0000
Message-ID: <375279.c2604603269@nixpkgs.nixlore.dev>
In-Reply-To: <375279@nixpkgs.nixlore.dev>
References: <375279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375279#issuecomment-2604603269
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! There's a problem though, while this does work and enables the QT support on Chrome, I'm still not able to see the menu entries in the KDE global menu. It worked before when I used other settings in the derivation, but the result of the derivation would have ./result/bin/google-chrome-stable be all messed up. Any ideas?
