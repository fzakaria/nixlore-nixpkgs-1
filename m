From: "Zygmut" <Zygmut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.fasthtml: 0.2.1; python312Packages.fastlite: 0.0.7; python312Packages.sqlite-minutils: init 3.36.0.post4-unstable-2024-07-22
Date: Sun, 04 Aug 2024 13:57:20 +0000
Message-ID: <331387.c2267552903@nixpkgs.nixlore.dev>
In-Reply-To: <331387@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387#issuecomment-2267552903
X-GitHub-Login: Zygmut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI. Trying to use `fasthtml` the dependecy checker throws an error due to `uvicorn` not having the required version:

>   - uvicorn>=0.30 not satisfied by version 0.29.

[This PR](https://github.com/NixOS/nixpkgs/pull/317304) should fix the issue
