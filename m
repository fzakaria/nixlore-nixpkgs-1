From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Tue, 10 Sep 2024 02:15:40 +0000
Message-ID: <336646.c2339475018@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2339475018
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libllvm

glscopeclient is GPU accelerated. GPU accelerated software uses libllvm to compile shaders.
Without this the program won't start.
