From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 29 Oct 2024 21:47:53 +0000
Message-ID: <312995.r2403128559@nixpkgs.nixlore.dev>
In-Reply-To: <312995@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#pullrequestreview-2403128559
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a clang vs gcc issue. can use clang on linux like:
```
nix-build -E 'with import ./.{}; fermi2.override { stdenv = clangStdenv; }'
```
