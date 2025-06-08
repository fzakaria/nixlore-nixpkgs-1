From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceVarsWith: Have a way to ignore failed replacements
Date: Sun, 08 Jun 2025 13:36:11 +0000
Message-ID: <414865.c2954083512@nixpkgs.nixlore.dev>
In-Reply-To: <414865@nixpkgs.nixlore.dev>
References: <414865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414865#issuecomment-2954083512
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The decision to change from "ignore non-existing replacements" with `substituteAll` & Co to the current behavior behavior was very deliberate. I don't think we want to go the other direction again.

@philiptaron WDYT?
