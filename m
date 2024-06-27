From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: add completions for crane and gcrane
Date: Thu, 27 Jun 2024 19:45:13 +0000
Message-ID: <322751.c2195542574@nixpkgs.nixlore.dev>
In-Reply-To: <322751@nixpkgs.nixlore.dev>
References: <322751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322751#issuecomment-2195542574
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified this on x86_64-linux with fish (via `nix profile install github:nixos/nixpkgs/pull/322751/head#go-containerregistry`), and since both tools are implemented via Cobra, I'm quite confident that it works for other shells and systems.
