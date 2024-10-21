From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buck2: crashes on aarch64 with a 16k page size
Date: Mon, 21 Oct 2024 00:13:42 +0000
Message-ID: <348698.c2425312129@nixpkgs.nixlore.dev>
In-Reply-To: <348698@nixpkgs.nixlore.dev>
References: <348698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348698#issuecomment-2425312129
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by https://github.com/NixOS/nixpkgs/pull/348911, which includes https://github.com/facebook/buck2/pull/693
