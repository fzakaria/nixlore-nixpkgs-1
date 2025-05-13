From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 06:40:13 +0000
Message-ID: <406649.r2835431388@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#pullrequestreview-2835431388
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this!

Note, that `nixf-diagnose` doesn't seem to follow the [treefmt formatter specification](https://treefmt.com/formatters-spec/) right now. To make use of this in CI eventually, it would need to support calling with multiple files as arguments and without the `--input` prefix for them.
