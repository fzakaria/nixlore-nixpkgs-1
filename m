From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: show system name in stateVersion warning
Date: Sat, 22 Mar 2025 15:02:48 +0000
Message-ID: <391388.c2745310933@nixpkgs.nixlore.dev>
In-Reply-To: <391388@nixpkgs.nixlore.dev>
References: <391388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391388#issuecomment-2745310933
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the linked discourse thread, adding hostname in a one-off way to warnings/errors (as this PR does) doesn't substantively improve the debugging situation. It'd have to be added to every single warning/error in that case.

Module system debugging _is awful_ but this doesn't seem to be a sustainable solution.
