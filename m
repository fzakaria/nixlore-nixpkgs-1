From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat-extras: set pname to executable name
Date: Fri, 26 Jan 2024 09:56:36 +0000
Message-ID: <283578.c1911775465@nixpkgs.nixlore.dev>
In-Reply-To: <283578@nixpkgs.nixlore.dev>
References: <283578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283578#issuecomment-1911775465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the easiest way to make bat-extras scripts runnable directly as flakes, e.g. nix run nixpkgs#bat-extras.batgrep. There are other ways but this one is nice and simple.

The correct way to fix that, is to set meta.mainProgram
