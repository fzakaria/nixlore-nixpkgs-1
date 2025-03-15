From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdevelop: add desktop shortcut
Date: Sat, 15 Mar 2025 20:11:04 +0000
Message-ID: <389875.r2688288971@nixpkgs.nixlore.dev>
In-Reply-To: <389875@nixpkgs.nixlore.dev>
References: <389875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389875#pullrequestreview-2688288971
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reusing `pname` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
