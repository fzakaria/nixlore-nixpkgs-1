From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Wed, 02 Apr 2025 22:28:29 +0000
Message-ID: <395559.c2773872270@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2773872270
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any downside to use `subPackages = [ "cmd/jjui" ];`? It seems to make the package build faster for me.

Very good question. I'm not one of the maintainers and have very limited familiarity with go, so I'm not comfortable making that change.

It certainly builds faster and in a (very short) test it seems to work just fine.
