From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: 2.12.2 -> 2.13.2
Date: Thu, 10 Oct 2024 00:45:09 +0000
Message-ID: <323882.c2403679004@nixpkgs.nixlore.dev>
In-Reply-To: <323882@nixpkgs.nixlore.dev>
References: <323882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323882#issuecomment-2403679004
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarConfigHook` is part of the [documented way to build Yarn packages](https://nixos.org/manual/nixpkgs/unstable/#javascript-yarn)

`cargo-tauri.hook` is also the way most Tauri apps should be built now. Not sure why it's being removed here?
