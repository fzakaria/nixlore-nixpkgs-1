From: "tangowithfoxtrot" <tangowithfoxtrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bws: 0.4.0 -> 1.0.0
Date: Sun, 29 Sep 2024 16:39:59 +0000
Message-ID: <345210.c2381421066@nixpkgs.nixlore.dev>
In-Reply-To: <345210@nixpkgs.nixlore.dev>
References: <345210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345210#issuecomment-2381421066
X-GitHub-Login: tangowithfoxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221, I'm still trying to wrap my head around Nix. What do I need to do to be able to `nix-build -A bws`, other than moving the files into `pkgs/by-name/bw/bws` and renaming `default.nix` to `package.nix`?

Is there a manifest that I have to add the `bws` "attribute" to somewhere?
