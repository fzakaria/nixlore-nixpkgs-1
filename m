From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: remove references to ocaml
Date: Thu, 30 Jan 2025 11:56:03 +0000
Message-ID: <377940.c2624290186@nixpkgs.nixlore.dev>
In-Reply-To: <377940@nixpkgs.nixlore.dev>
References: <377940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377940#issuecomment-2624290186
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will defer to @vbgl & @ulrikstrid on this one since they are far more
knowledgeable about the OCaml ecosystem. Is it that some of these
`buildInputs` should be `nativeBuildInputs`? Is this something inherent
to `buildDunePackage`? Is it with one of the specific depedencies?
