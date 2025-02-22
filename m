From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustowl
Date: Sat, 22 Feb 2025 07:47:56 +0000
Message-ID: <383059.c2676077851@nixpkgs.nixlore.dev>
In-Reply-To: <383059@nixpkgs.nixlore.dev>
References: <383059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383059#issuecomment-2676077851
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I was trying to build the main rust executable itself, not a plugin.
I'm assuming the plugins just bundle a prebuilt binary with them, which may or may not work without autopatchelf-ing it.
This is just a guess, haven't looked at any of the plugin code.
