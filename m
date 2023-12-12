From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts: Fix remaining issues with `.lua` suffixes and `scriptName`
Date: Tue, 12 Dec 2023 19:15:07 +0000
Message-ID: <273799.c1852655696@nixpkgs.nixlore.dev>
In-Reply-To: <273799@nixpkgs.nixlore.dev>
References: <273799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273799#issuecomment-1852655696
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 273799` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 11 packages built:

Aside from `simple-mpv-webui`, all the rebuilds *aren't* dir-packaged:
there is functionally no change, but the text of `installPhase` changed... in the `if` branch which isn't taken.
