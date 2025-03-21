From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Fri, 21 Mar 2025 20:06:40 +0000
Message-ID: <332358.c2744343267@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2744343267
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the `log.txt` in the user folder the plugins fails to load due to `Symbol not found: _json_array`.
For some reason the used `jansson` library isn't available 🤔 

**Update:** `libRack.dylib` does link to `libjansson.4.dylib` in the nix store, which deviates from the pre-build Rack as it links dependencies statically…
