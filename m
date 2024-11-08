From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno-cli: init at 1.34.2, bruno: 1.34 -> 1.34.2
Date: Fri, 08 Nov 2024 01:28:42 +0000
Message-ID: <354339.c2463571435@nixpkgs.nixlore.dev>
In-Reply-To: <354339@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339#issuecomment-2463571435
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not totally obviate https://github.com/NixOS/nixpkgs/pull/354103 because e.g. that [adds back the giflib workaround](https://github.com/NixOS/nixpkgs/pull/354103/commits/cc0b65fb0495a005880312ddb901da8621b1aec4) needed to make things work for macOS installs where giflib has been installed via homebrew.
