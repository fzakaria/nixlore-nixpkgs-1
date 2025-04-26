From: "CarterLi" <CarterLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Sat, 26 Apr 2025 04:18:16 +0000
Message-ID: <401717.c2831825556@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-2831825556
X-GitHub-Login: CarterLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI python is a hard dep due to https://github.com/fastfetch-cli/fastfetch/blob/dev/completions/fastfetch.fish#L106. Still that's likely a non-issue, most systems will have python in the closure already.

We always check python's existance before using it. If python3 is not installed, the shell completion wont work but no errors will be generated.
