From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak NixOS service makes some apps fail to open URLs
Date: Thu, 28 Nov 2024 20:51:43 +0000
Message-ID: <359951.c2506746276@nixpkgs.nixlore.dev>
In-Reply-To: <359951@nixpkgs.nixlore.dev>
References: <359951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359951#issuecomment-2506746276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/189851

You need to make sure you import necessary environment variables into your activation environment.
