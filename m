From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsPlain.<system>: init
Date: Thu, 24 Jul 2025 16:14:06 +0000
Message-ID: <423281.c3114061947@nixpkgs.nixlore.dev>
In-Reply-To: <423281@nixpkgs.nixlore.dev>
References: <423281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423281#issuecomment-3114061947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, we could add memoization directly into the Nixpkgs entrypoint without exposing those system -> pkgs attributes.

Would more users benefit from this without having to opt-in on it? Sounds like it and as such better.
