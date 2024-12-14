From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: git rev parsing for .version-suffix prints unwanted errors
Date: Sat, 14 Dec 2024 18:12:08 +0000
Message-ID: <365222.c2543237525@nixpkgs.nixlore.dev>
In-Reply-To: <365222@nixpkgs.nixlore.dev>
References: <365222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365222#issuecomment-2543237525
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of checking if the `.git` directory exists, I will probably just capture stderr that will avoid the error being shown.

Sounds good to me! Maybe you could still show the error in `-v` mode?
