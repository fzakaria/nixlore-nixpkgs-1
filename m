From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemminx: use headless jdk for maven; java-language-server: use headless jdk for maven
Date: Mon, 22 Jul 2024 14:14:33 +0000
Message-ID: <329115.c2243071978@nixpkgs.nixlore.dev>
In-Reply-To: <329115@nixpkgs.nixlore.dev>
References: <329115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329115#issuecomment-2243071978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set environment.noXlibs = true, add the package as a dependency of your system and rebuild. It will fail with something related to Wayland.
