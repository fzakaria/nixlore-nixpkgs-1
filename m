From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Fri, 30 Aug 2024 10:02:14 +0000
Message-ID: <331150.c2320725875@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2320725875
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew :sweat:, it wasn't super straightforward , but I managed to properly bisect Avalonia build as well. Here is the PR which broke a build for us - https://github.com/AvaloniaUI/Avalonia/pull/13840 . I suspect it has something to do with either paths or date handling inside nix build sandbox. 
I'm going on a short vacation for about a week, so feel free to look for a solution to this problem while I'll be away from my PC.
