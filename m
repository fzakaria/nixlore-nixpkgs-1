From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `wineWowPackages`: No printers found
Date: Sun, 28 Apr 2024 14:42:30 +0000
Message-ID: <307042.c2081508298@nixpkgs.nixlore.dev>
In-Reply-To: <307042@nixpkgs.nixlore.dev>
References: <307042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307042#issuecomment-2081508298
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the troubles, we've seen around WineWOW trying to call into 64bit libraries, might be worth a try to make it use the 32bit cups libraries. See https://github.com/NixOS/nixpkgs/pull/238991 cc @SuperSamus 

Would also be interesting what your case does in the new WineWOW64 build.
