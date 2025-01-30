From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 30 Jan 2025 21:15:21 +0000
Message-ID: <359496.c2625610287@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2625610287
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know what the issue is with the other packages and have fixes for them, the problem is that the fonts build just fine locally and if I move `fonttools` to `nativeBuildInputs` it fails.

`nativeBuildInputs` is for packages that generate source code. (And `fontforge` belongs in your `buildInputs`.

Also, all python packages in a derivation are supplied without the `python3Packages` prefix. I'll go give you the suggestions now.
