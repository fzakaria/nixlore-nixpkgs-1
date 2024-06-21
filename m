From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: 0.1.1 -> 0.2.0
Date: Fri, 21 Jun 2024 21:52:05 +0000
Message-ID: <321418.c2183510756@nixpkgs.nixlore.dev>
In-Reply-To: <321418@nixpkgs.nixlore.dev>
References: <321418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321418#issuecomment-2183510756
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this indirectly broke `gamescope`. As I understand it, it depends on version `<0.2.0`. Since it couldn't find it anymore, it tried to build the included Meson subproject and failed because it doesn't `patchShebangs` the Python tool.
