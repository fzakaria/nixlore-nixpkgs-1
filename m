From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Python3Packages.paddlepaddle-gpu
Date: Fri, 06 Jun 2025 15:58:57 +0000
Message-ID: <414306.c2949733135@nixpkgs.nixlore.dev>
In-Reply-To: <414306@nixpkgs.nixlore.dev>
References: <414306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414306#issuecomment-2949733135
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this already covered by `paddlepaddle.override { cudaSupport = true; }`?
