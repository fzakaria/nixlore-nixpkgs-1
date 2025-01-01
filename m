From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Wed, 01 Jan 2025 12:36:47 +0000
Message-ID: <301666.c2566991446@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2566991446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that SDL2 would give you the correct `sdl2-config --libs` when cross-compiling. (Though this package can't really be cross-compiled anyway.)
