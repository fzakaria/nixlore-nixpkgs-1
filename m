From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libffi
Date: Wed, 10 Jan 2024 09:41:01 +0000
Message-ID: <279955.c1884501714@nixpkgs.nixlore.dev>
In-Reply-To: <279955@nixpkgs.nixlore.dev>
References: <279955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279955#issuecomment-1884501714
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the problem is not in `libffi`, but in `amdgpu-pro`. Proposed the possible fix as https://github.com/NixOS/nixpkgs/pull/280002
