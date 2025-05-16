From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix calendar again after icu77 switch
Date: Fri, 16 May 2025 18:16:54 +0000
Message-ID: <407537.c2887393873@nixpkgs.nixlore.dev>
In-Reply-To: <407537@nixpkgs.nixlore.dev>
References: <407537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407537#issuecomment-2887393873
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which (nixpkgs package) attribute does this affect? I tried `nix-build -A thunderbird`, but that resolves to name "thunderbird-128.10.0esr" and seems to be unaffected by the issue (I see calendar in it on release-24.11 branch) and this PR (same Nix store path before/after this PR)?
