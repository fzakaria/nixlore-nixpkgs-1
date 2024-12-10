From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Camelot fails because of missing ghostscript dependency
Date: Tue, 10 Dec 2024 13:12:07 +0000
Message-ID: <362939.c2531599600@nixpkgs.nixlore.dev>
In-Reply-To: <362939@nixpkgs.nixlore.dev>
References: <362939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362939#issuecomment-2531599600
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it sounds like it makes it easy to use packages from various versions of nixpkgs. 

Maybe, but I used it for managing my python projects. See: https://devenv.sh/supported-languages/python/#languagespythondirectory

specifying camelot somewhere like `languages.python.uv.package` should work because this way the package installation doesn't depend on Nix, but will still be managed by Nix ecosystem.
