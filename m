From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: drop build-time dependency on GHC
Date: Fri, 08 Nov 2024 16:58:07 +0000
Message-ID: <354538.c2465280703@nixpkgs.nixlore.dev>
In-Reply-To: <354538@nixpkgs.nixlore.dev>
References: <354538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354538#issuecomment-2465280703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the shebang and the shell options that this might change. Do we need to do some `set -e` etc.? The docs for writeShellApplication suggest that this does a bit more than writeShellScriptBin.
