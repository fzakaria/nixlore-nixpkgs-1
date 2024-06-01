From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker images built through `pkgsCross`+`pkgsMusl` contain build host artifacts
Date: Sat, 01 Jun 2024 05:04:29 +0000
Message-ID: <316114.c2143295919@nixpkgs.nixlore.dev>
In-Reply-To: <316114@nixpkgs.nixlore.dev>
References: <316114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316114#issuecomment-2143295919
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to do it in a non-invasive way as https://github.com/NixOS/nixpkgs/pull/316334. Please give it a try.
