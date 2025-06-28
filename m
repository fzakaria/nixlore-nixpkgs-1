From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unicode-paracode: does not work since latest python update
Date: Sat, 28 Jun 2025 02:45:20 +0000
Message-ID: <419447.c3014859837@nixpkgs.nixlore.dev>
In-Reply-To: <419447@nixpkgs.nixlore.dev>
References: <419447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419447#issuecomment-3014859837
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could open a PR that switches the package from `python3Packages` to `python312Packages`. Make sure to include a comment with the reason: https://github.com/NixOS/nixpkgs/pull/416728
