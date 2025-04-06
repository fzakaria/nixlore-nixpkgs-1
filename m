From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/gale: can't use it
Date: Sun, 06 Apr 2025 18:57:38 +0000
Message-ID: <396148.c2781566024@nixpkgs.nixlore.dev>
In-Reply-To: <396148@nixpkgs.nixlore.dev>
References: <396148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396148#issuecomment-2781566024
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case I think the best option would be if we used `which steam` to get the steam path.
There's probably a rust library that can do it.

Here's the relevant code that would need to be edited:
https://github.com/Kesomannen/gale/blob/12c730a8fa19c6a869776704964ea05b515e30c8/src-tauri/src/prefs/mod.rs#L235-L238
