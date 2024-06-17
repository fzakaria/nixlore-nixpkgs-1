From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Mon, 17 Jun 2024 03:23:27 +0000
Message-ID: <310234.c2172104026@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2172104026
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi `addDriverRunpath` is the current preference over `addOpenGLRunpath`

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/cuda.section.md may be helpful as well
