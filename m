From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homebox: 0.19.0 -> 0.20.2
Date: Sun, 29 Jun 2025 20:15:36 +0000
Message-ID: <421105.c3017060476@nixpkgs.nixlore.dev>
In-Reply-To: <421105@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105#issuecomment-3017060476
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jun 29 16:14:11 azog api[1158465]: Could not start dynamically linked executable: /nix/store/a8vak4f76xk9jypn1alq6za5qrs762lb-homebox-0.20.0/bin/api
Jun 29 16:14:11 azog api[1158465]: NixOS cannot run dynamically linked executables intended for generic
Jun 29 16:14:11 azog api[1158465]: linux environments out of the box. For more information, see:
Jun 29 16:14:11 azog api[1158465]: https://nix.dev/permalink/stub-ld
```
looking to see how we created a dynamically linked executable
