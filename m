From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: add user-given path to ReadWritePaths
Date: Wed, 15 Jan 2025 05:52:43 +0000
Message-ID: <373114.r2551602671@nixpkgs.nixlore.dev>
In-Reply-To: <373114@nixpkgs.nixlore.dev>
References: <373114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373114#pullrequestreview-2551602671
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Tested against my system, which puts things under `/var/lib/garage`, and it didn't seem to change my unit config.

One little nit but otherwise :heavy_check_mark:

Reviewed-by: mjm <mjm@users.noreply.github.com>
