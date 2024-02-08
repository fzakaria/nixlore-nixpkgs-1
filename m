From: "rayanamal" <rayanamal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell regression: shells other than bash do not get the correct $PATH when --pure flag is used
Date: Thu, 08 Feb 2024 21:48:11 +0000
Message-ID: <286976.c1934986408@nixpkgs.nixlore.dev>
In-Reply-To: <286976@nixpkgs.nixlore.dev>
References: <286976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286976#issuecomment-1934986408
X-GitHub-Login: rayanamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to run nix-shell scripts with bash as interpreter, run an e.g. fish script with $PATH from bash as an argument, then in the fish script get the $PATH from $argv[1].
