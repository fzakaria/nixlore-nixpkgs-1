From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:13:08 +0000
Message-ID: <413657.c2949396169@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#issuecomment-2949396169
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general we should also avoid introducing more repackaged Electron apps (i.e. those that are built via unpacking existing built binaries) and instead build them from source (see #296939)
