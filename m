From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/gale: can't use it
Date: Sun, 06 Apr 2025 19:05:22 +0000
Message-ID: <396148.c2781574561@nixpkgs.nixlore.dev>
In-Reply-To: <396148@nixpkgs.nixlore.dev>
References: <396148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396148#issuecomment-2781574561
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's weird is that `steam_exe_path` isn't even used to deduce the location of the Steam folder.
See https://github.com/Kesomannen/gale/blob/12c730a8fa19c6a869776704964ea05b515e30c8/src-tauri/src/profile/launch/platform.rs#L165-L175

So AFAICT steam_exe_path is just unused on Linux. (Well, there's logic that validates that it actually points to a steam exe, but I couldn't find anything else using it)
