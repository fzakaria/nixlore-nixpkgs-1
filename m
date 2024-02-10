From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libglvnd doesn't work when using from programs built with sanitizers
Date: Sat, 10 Feb 2024 12:59:31 +0000
Message-ID: <287763.c1937001878@nixpkgs.nixlore.dev>
In-Reply-To: <287763@nixpkgs.nixlore.dev>
References: <287763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287763#issuecomment-1937001878
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since sanitizers are most commonly only used when developing software, a workaround for this is setting `LD_LIBRARY_PATH` in `shellHook` of your devShell.
