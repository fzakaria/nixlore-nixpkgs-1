From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scapy
Date: Sat, 01 Jun 2024 21:36:16 +0000
Message-ID: <304452.c2143598312@nixpkgs.nixlore.dev>
In-Reply-To: <304452@nixpkgs.nixlore.dev>
References: <304452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304452#issuecomment-2143598312
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor maybe the issue is similar to what is in this PR : https://github.com/NixOS/nixpkgs/pull/311198

`distutil` is deprecated in Python 3.12, if it is used in tests, it can make them fail.

See a dirty fix here : 
https://github.com/NixOS/nixpkgs/pull/311198/files#diff-012c242d01089dc8e5e8160be601a2b613cee2d556bedc50539c101170c9c2d0R38-R41
