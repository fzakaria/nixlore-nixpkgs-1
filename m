From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-udev-rules: unstable-2020-08-31 -> 0-unstable-2026-12-06
Date: Thu, 10 Dec 2026 19:08:13 +0000
Message-ID: <599502.rc4877694666@nixpkgs.nixlore.dev>
In-Reply-To: <599502.patch.a22ae4c55745@nixpkgs.nixlore.dev>
References: <599502@nixpkgs.nixlore.dev> <599502.patch.a22ae4c55745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599502#discussion_r4877694666
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210190813.hBU8VCINACsGA8F3c-khRYQ0J5JaExBCJjKiEgQccoY@z>

> diff --git a/pkgs/by-name/nu/numworks-udev-rules/update.sh b/pkgs/by-name/nu/numworks-udev-rules/update.sh
> @@ -1,3 +1,3 @@
>  #!/bin/sh
>  
> -wget -O 50-numworks-calculator.rules "https://workshop.numworks.com/files/drivers/linux/50-numworks-calculator.rules"
> +wget -O 50-numworks-calculator.rules "https://cdn.numworks.com/7f1677ec/50-numworks-calculator.rules"

is this url fixed to a specific version, or will it pull updates as well?
