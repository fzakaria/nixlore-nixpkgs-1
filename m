From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Wed, 29 Jan 2025 00:06:33 +0000
Message-ID: <376133.c2620304992@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#issuecomment-2620304992
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a working onnxsim derivation for a slightly older version of onnxsim, thanks to @basile-henry, which I've adapted/updated for 0.4.36 and combined with some of your derivation @osbm. The result is in this commit: https://github.com/acairncross/nixpkgs/commit/1741129bb834d2e9271d8cddfde407194f391729

I suspect you were mainly missing the  `dontUseCmakeConfigure` option in order to use the pre-built `onnx` package.

I'm happy for you to take that commit to put in this PR if you want to. If not I can make a new PR
