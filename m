From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Wed, 17 Apr 2024 00:09:13 +0000
Message-ID: <303416.c2060098386@nixpkgs.nixlore.dev>
In-Reply-To: <303416@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#issuecomment-2060098386
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to somehow break meson.

Should be fixed by https://github.com/mesonbuild/meson/commit/1b9eb6f3134d61c5ea0026ac95d807aab812c414
