From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reformat Nixpkgs
Date: Tue, 07 Jan 2025 20:29:35 +0000
Message-ID: <322520.c2576164701@nixpkgs.nixlore.dev>
In-Reply-To: <322520@nixpkgs.nixlore.dev>
References: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2576164701
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed solution: Check formatting on pushes, if non-conformant, auto-commit to master a reformat

This is only relevant for pushes regarding a change in the definition of the formatter used for CI, right?

Wouldn't it be better to just be more diligent to reformat nixpkgs (and/or have CI verify that fact) on the few occasions that the formatter definition is actually changed, without any auto-commit business?
