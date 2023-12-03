From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ./cache/zoxide/init.nu uses deprecated nushell syntax
Date: Sun, 03 Dec 2023 19:22:05 +0000
Message-ID: <271898.c1837574466@nixpkgs.nixlore.dev>
In-Reply-To: <271898@nixpkgs.nixlore.dev>
References: <271898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271898#issuecomment-1837574466
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't realize that the latest zoxide release (`v0.9.2`) still [uses the old syntax](https://github.com/ajeetdsouza/zoxide/blob/1bfcdfacf22fe22ff05ad2813aac7c0d14dfba36/templates/nushell.txt#L42).  It's only `main` which [has the fix](https://github.com/ajeetdsouza/zoxide/blob/3022cf3686b85288e6fbecb2bd23ad113fd83f3b/templates/nushell.txt#L42).
