From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: make wayland/x11 libs dependend on eglPlatform
Date: Mon, 07 Oct 2024 19:08:35 +0000
Message-ID: <344318.c2397681136@nixpkgs.nixlore.dev>
In-Reply-To: <344318@nixpkgs.nixlore.dev>
References: <344318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344318#issuecomment-2397681136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options are only required because upstream is doing them wrong. They are on by default instead of relying on the presence of the libraries.

I want to build a version of mesa which doesn't depend on xorg libraries to achieve a smaller system.
