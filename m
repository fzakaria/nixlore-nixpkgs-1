From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 2ship2harkinian
Date: Fri, 07 Jun 2024 02:45:28 +0000
Message-ID: <316326.c2153751204@nixpkgs.nixlore.dev>
In-Reply-To: <316326@nixpkgs.nixlore.dev>
References: <316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316326#issuecomment-2153751204
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2ship doesn't segfault when built with  `hardeningEnable = [ "pie" ];` :satisfied:
Please test https://github.com/NixOS/nixpkgs/pull/317889
