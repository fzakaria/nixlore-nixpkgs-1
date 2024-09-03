From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastapi: fix name clash with fastapi-cli
Date: Tue, 03 Sep 2024 12:49:03 +0000
Message-ID: <338952.c2326441221@nixpkgs.nixlore.dev>
In-Reply-To: <338952@nixpkgs.nixlore.dev>
References: <338952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338952#issuecomment-2326441221
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative I could see would be to remove the `fastapi` executable from fastapi-cli instead of fastapi, as fastapi-cli is being used as a module in fastapi. That would avoid breaking uses-cases like `nix run nixpkgs#python3Packages.fastapi`.

EDIT: Or rename the `fastapi` executable from fastapi-cli to `fastapi-cli`
