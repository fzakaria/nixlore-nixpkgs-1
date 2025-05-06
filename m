From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Tue, 06 May 2025 10:59:03 +0000
Message-ID: <402472.c2854145793@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2854145793
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it would be a good to set hydraPlatforms to *unix except darwin* since no one will use mold on macos and if someone does, it's cross-compilation where many packages need to be compiled and mold even compiles faster than glibc
