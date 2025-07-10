From: "J0wsper" <J0wsper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fastapi-cli: handle missing optional-dependencies in uvicorn
Date: Thu, 10 Jul 2025 14:10:35 +0000
Message-ID: <365075.c3057628679@nixpkgs.nixlore.dev>
In-Reply-To: <365075@nixpkgs.nixlore.dev>
References: <365075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365075#issuecomment-3057628679
X-GitHub-Login: J0wsper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this problem is still ongoing and I have started running into it with poetry2nix. I've installed the latest version of uvicorn (0.35.0) with poetry.lock listing uvicorn <1 as a dependency for mlflow 3.1.1 in the latest major release of python (3.13). this problem also persists with python 3.11 and python 3.12.
