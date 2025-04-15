From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: raylib
Date: Tue, 15 Apr 2025 10:47:25 +0000
Message-ID: <371367.c2804635177@nixpkgs.nixlore.dev>
In-Reply-To: <371367@nixpkgs.nixlore.dev>
References: <371367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371367#issuecomment-2804635177
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raylib's glfw shouldn't be getting built at all, since we disable that with a flag. Are you sure you are trying to build the package without modifying anything?
