From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Harlequin fails to start with theme-related error message
Date: Mon, 16 Dec 2024 12:54:16 +0000
Message-ID: <364867.c2545559086@nixpkgs.nixlore.dev>
In-Reply-To: <364867@nixpkgs.nixlore.dev>
References: <364867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364867#issuecomment-2545559086
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, we could also inline textual 0.82.0 for harlequin specifically. Other packages have been doing similar things in the past. [Prusa Slicer](https://github.com/NixOS/nixpkgs/blob/3566ab7246670a43abd2ffa913cc62dad9cdf7d5/pkgs/applications/misc/prusa-slicer/default.nix#L43-L66) comes to mind.
