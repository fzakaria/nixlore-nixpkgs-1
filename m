From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wivrn: 0.19 -> 0.20
Date: Sun, 20 Oct 2024 17:04:41 +0000
Message-ID: <349910.c2425126426@nixpkgs.nixlore.dev>
In-Reply-To: <349910@nixpkgs.nixlore.dev>
References: <349910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349910#issuecomment-2425126426
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be called with `pkgs.qt6Packages.callPackage` since the dashboard uses Qt 6
