From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellFull: 0.88.1 -> 0.89.0
Date: Sun, 14 Jan 2024 15:48:29 +0000
Message-ID: <279928.c1890988132@nixpkgs.nixlore.dev>
In-Reply-To: <279928@nixpkgs.nixlore.dev>
References: <279928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279928#issuecomment-1890988132
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

everytime there is a nushell update, the plugins need to have their hash updated too.
I know I've needed to make a proper update script for sometime now.
in the meanwhile here is the following PR to unbreak the plugins
https://github.com/NixOS/nixpkgs/pull/280955
