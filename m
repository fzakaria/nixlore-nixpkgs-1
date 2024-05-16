From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: update to 2024-03-10 and enabled tests
Date: Thu, 16 May 2024 12:55:06 +0000
Message-ID: <294911.c2115176837@nixpkgs.nixlore.dev>
In-Reply-To: <294911@nixpkgs.nixlore.dev>
References: <294911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294911#issuecomment-2115176837
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are Linux-only because they were added as almost-leaf dep to a GUI thing and who knows if the package as written makes sense on macOS. Sometimes a mere addition of darwin to meta.platforms works! Me too, I am clueless about all specifics on macOS.
