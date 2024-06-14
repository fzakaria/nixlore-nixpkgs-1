From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Fri, 14 Jun 2024 21:06:22 +0000
Message-ID: <319907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build-support/ocaml: deprecate minimumOCamlVersion

It's been a long time since `minimumOCamlVersion` is deprecated.
I think, it is time to end it's existence.

Only 17 packages using it. And commits can be squashed if necessary.

CC @vbgl @ulrikstrid @alizter @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319907
base-commit: de68bb0a2214228974d46d5dfb4be4e850adaba2
