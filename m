From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: add interact support
Date: Wed, 09 Jul 2025 00:18:01 +0000
Message-ID: <421942.c3050646860@nixpkgs.nixlore.dev>
In-Reply-To: <421942@nixpkgs.nixlore.dev>
References: <421942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421942#issuecomment-3050646860
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not happy with the closure size either, but I have enabled it by default because,

- It is mentioned in the tutorial
- The officially shipped precompiled Windows binary includes `proverif_interact`

If it should be disabled by default, can we add a separate GUI package like `proverifWithGui`?
