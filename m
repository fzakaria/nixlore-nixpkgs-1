From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.73 -> 4.0.8
Date: Wed, 07 May 2025 05:27:28 +0000
Message-ID: <380263.c2857100740@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263#issuecomment-2857100740
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't spin up a nixpkgs-review without getting this error:
```
review-shell> building '/nix/store/iy5j9psjmjpsmyvbb6m20cccd5v17744-review-shell.drv'
review-shell> /nix/store/pgvapr3hh6908py104v21zci7dfjvhbh-stdenv-linux/setup: line 857: source: /nix/store/knq3kzjdqhb19adgd8rga3sy4khj2zw7-tetrio-plus-0.27.7: cannot execute binary file
error: builder for '/nix/store/iy5j9psjmjpsmyvbb6m20cccd5v17744-review-shell.drv' failed with exit code 126;
       last 1 log lines:
       > /nix/store/pgvapr3hh6908py104v21zci7dfjvhbh-stdenv-linux/setup: line 857: source: /nix/store/knq3kzjdqhb19adgd8rga3sy4khj2zw7-tetrio-plus-0.27.7: cannot execute binary file
       For full logs, run:
         nix log /nix/store/iy5j9psjmjpsmyvbb6m20cccd5v17744-review-shell.drv
┏━ 1 Errors:
┃ error: builder for '/nix/store/iy5j9psjmjpsmyvbb6m20cccd5v17744-review-shell.drv' failed with exit code 126;
┃        last 1 log lines:
┃        > /nix/store/pgvapr3hh6908py104v21zci7dfjvhbh-stdenv-linux/setup: line 857: source: /nix/store/knq3kzjdqhb19adgd8rga3sy4khj2zw7-tetrio-plus-0.27.7: cannot execute binary file
┃        For full logs, run:
┃          nix log /nix/store/iy5j9psjmjpsmyvbb6m20cccd5v17744-review-shell.drv
```
