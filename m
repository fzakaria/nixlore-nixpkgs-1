From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 17:09:38 +0000
Message-ID: <265735.c1807185976@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#issuecomment-1807185976
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that you need to distribute the `LICENSE` file of the pdfium-binaries tarball, which contains the licenses for third-party components built into the binaries. I'm not sure if this is done already.

Update: I suppose it's included, as you seem to extract the whole tarball and distribute all of its contents.
