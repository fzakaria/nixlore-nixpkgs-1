From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 12:33:20 +0000
Message-ID: <310027.c2182667093@nixpkgs.nixlore.dev>
In-Reply-To: <310027@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#issuecomment-2182667093
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre @superherointj thanks for the feedback.

In the first commit I applied:


  * change sha256 -> hash
  * removed withs
  * documented where the build args come from
  * removed pname usage
  * added meta.changelog

In the 2nd commit I moved the package to `pkgs/by-name` and applied `nixfmt`
