From: "enkerewpo" <enkerewpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: crosscompile perl failed with xconfig.h:114:3: error: invalid preprocessing directive #HAS_FDOPENDIR
Date: Sun, 22 Jun 2025 13:12:38 +0000
Message-ID: <418939.c2994208665@nixpkgs.nixlore.dev>
In-Reply-To: <418939@nixpkgs.nixlore.dev>
References: <418939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418939#issuecomment-2994208665
X-GitHub-Login: enkerewpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, that patch seems fixed the cross compilation error on `loongarch64-linux` perl!
