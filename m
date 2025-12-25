From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: node_modules fix, cache location fix
Date: Thu, 25 Dec 2025 13:04:34 +0000
Message-ID: <419893.c3691423555@nixpkgs.nixlore.dev>
In-Reply-To: <419893@nixpkgs.nixlore.dev>
References: <419893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419893#issuecomment-3691423555
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with this fix:
```
/nix/store/4b3bj8yv9aqh4kjdy6zlaj8sqmadgbvc-emscripten-4.0.21/share/emscripten/locate_cache.sh: line 1: which: command not found
dirname: missing operand
```
