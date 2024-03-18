From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive
Date: Mon, 18 Mar 2024 08:40:42 +0000
Message-ID: <293315.c2003207718@nixpkgs.nixlore.dev>
In-Reply-To: <293315@nixpkgs.nixlore.dev>
References: <293315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293315#issuecomment-2003207718
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing kdenlive  24.02.0 via pkgs.kdePackages.kdenlive (instead of libsForQt5.kdenlive and switching to plasma 6 in general) solved the issue for me. My project is rendering without issues in kdenlive.
