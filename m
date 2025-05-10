From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sat, 10 May 2025 20:38:04 +0000
Message-ID: <398122.c2869145399@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#issuecomment-2869145399
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #404466, where I implemented the parse check inside the nix sandbox, thus allowing to run nix 2.3 (and lix) securely.
