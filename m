From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: keep the `utillinux` alias until `node2nix` is phased out
Date: Mon, 21 Oct 2024 11:43:47 +0000
Message-ID: <349783.c2426438095@nixpkgs.nixlore.dev>
In-Reply-To: <349783@nixpkgs.nixlore.dev>
References: <349783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349783#issuecomment-2426438095
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I started on that, but we also need another patch to get rid of `stdenv.isDarwin` etc. in the generated output. #341407 changed that which is good, but unfortunately without adjusting the code generator.
