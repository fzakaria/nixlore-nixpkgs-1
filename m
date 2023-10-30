From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Mon, 30 Oct 2023 12:48:28 +0000
Message-ID: <264250.r1704040066@nixpkgs.nixlore.dev>
In-Reply-To: <264250@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#pullrequestreview-1704040066
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Thanks!

Would you mind removing [`pipelinedb.nix`](https://github.com/NixOS/nixpkgs/blob/6cf8670e843abfd5c9d176bfd634dcabad2c0237/pkgs/servers/sql/postgresql/ext/pipelinedb.nix) and other references of `"11"` in [the extensions](https://github.com/NixOS/nixpkgs/tree/6cf8670e843abfd5c9d176bfd634dcabad2c0237/pkgs/servers/sql/postgresql/ext/)?

Reviewed-by: marsam <marsam@users.noreply.github.com>
