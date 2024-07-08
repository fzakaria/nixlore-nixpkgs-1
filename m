From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmap: 3.7 -> 3.9.1 + cuda build fix
Date: Mon, 08 Jul 2024 02:19:14 +0000
Message-ID: <308521.c2212855896@nixpkgs.nixlore.dev>
In-Reply-To: <308521@nixpkgs.nixlore.dev>
References: <308521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308521#issuecomment-2212855896
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that's a new requirement. Stole [the fix from ollama](https://github.com/NixOS/nixpkgs/pull/303230/files#diff-2aca10752eb46d47032e0280daaa651aaccb63a72dd3fbbc48d6365ba4bcd26aR89) and rebased.

---

Result of `nixpkgs-review pr 308521 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- colmap
- colmapWithCuda
