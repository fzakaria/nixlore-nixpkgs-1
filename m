From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Function for transforming store path contents
Date: Sun, 01 Dec 2024 02:28:17 +0000
Message-ID: <264541.c2509531641@nixpkgs.nixlore.dev>
In-Reply-To: <264541@nixpkgs.nixlore.dev>
References: <264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264541#issuecomment-2509531641
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[if you have a practical use case let me know in #264541](https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1787496757)
I just tried to add a purescript module from a git repository. Unfortunately it had decided to include a module whose name collided with a module in my dependencies already, so it wasn't working. I used `builtins.path` to filter that file out of the source, in order to use the package.
