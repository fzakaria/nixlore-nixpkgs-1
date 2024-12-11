From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Wed, 11 Dec 2024 18:35:19 +0000
Message-ID: <361077.c2536827231@nixpkgs.nixlore.dev>
In-Reply-To: <361077@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#issuecomment-2536827231
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't ignore the nixfmt point nor the `--replace-fail` one. They're both important.
> 
> The others would be _tolerable_ if not done (but should be done ideally), however without `meta.mainProgram`, `lib.getExe` and `nix run` may not work properly. But none of them are unrelated overall IMHO.

This is all good stuff, but this is essentially a simple update PR, and I don't think it makes sense to block it.
