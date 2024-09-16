From: "Blezz-tech" <Blezz-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kando: init at 1.4.0
Date: Mon, 16 Sep 2024 12:26:54 +0000
Message-ID: <337555.c2352775424@nixpkgs.nixlore.dev>
In-Reply-To: <337555@nixpkgs.nixlore.dev>
References: <337555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337555#issuecomment-2352775424
X-GitHub-Login: Blezz-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build Kando by adding `wayland-scanner` in `nativeBuildInputs`, `buildInputs`
