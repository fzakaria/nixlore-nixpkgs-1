From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Mon, 20 Jan 2025 02:03:54 +0000
Message-ID: <374944.r2561187473@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#pullrequestreview-2561187473
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a little bit of me that wants to avoid duplicating the
```nix
  passthru = {
    inherit sources;
    updateScript = ./update.sh;
  };
```
bit, since it's the same on both linux and darwin, but that's probably not worth it. Otherwise this looks good to me
