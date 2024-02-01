From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 09:48:31 +0000
Message-ID: <283175.rc1474138788@nixpkgs.nixlore.dev>
In-Reply-To: <283175.patch.59ef6fb3952a@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev> <283175.patch.59ef6fb3952a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#discussion_r1474138788
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix

Since this only affects PHP 8.1, the commit message should use `php81` tag, so that ofborg can build it automatically.
