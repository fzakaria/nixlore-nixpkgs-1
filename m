From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maple-font: 7.3 -> 7.4
Date: Thu, 03 Jul 2025 22:40:42 +0000
Message-ID: <422230.c3033874048@nixpkgs.nixlore.dev>
In-Reply-To: <422230@nixpkgs.nixlore.dev>
References: <422230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422230#issuecomment-3033874048
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The editorconfig check is failing:

> ERRO formatter | editorconfig-checker[1]: failed to apply with options '[-disable-indent-size]': exit status 1
> 
> pkgs/data/fonts/maple-font/hashes.json:
>         Wrong line endings or no final newline
> 
> 1 errors found
