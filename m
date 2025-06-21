From: "ulahello" <ulahello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnat
Date: Sat, 21 Jun 2025 05:04:59 +0000
Message-ID: <413309.c2993332630@nixpkgs.nixlore.dev>
In-Reply-To: <413309@nixpkgs.nixlore.dev>
References: <413309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413309#issuecomment-2993332630
X-GitHub-Login: ulahello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, this transitively affects the Alire package, which depends on gnat 13: https://hydra.nixos.org/build/298620469. Not sure if this worth opening a separate issue?
