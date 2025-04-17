From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 17 Apr 2025 13:25:47 +0000
Message-ID: <388735.c2812906221@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2812906221
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @drupol and @GaetanLepage for your feedback !

Two points not marked as resolved:
- fetchFromGitHub or fetchPypi, as @GaetanLepage mentioned that "When there are no tags on GitHub, it is preferable to use fetchPypi."
- `setuptools-scm` is required to build. I guess I could find ways around that with patches but it seems like it would add unneeded complexity.
