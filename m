From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 10:55:57 +0000
Message-ID: <421125.rc2428732196@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2417030574@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2417030574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2428732196
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

ups, missed this. People may want to check where the purlParts are defined? Sometimes i struggle to find the origin on unrelated matters,, especially once they are defined in a generic mapper (e.g. build python derivation or similar)?

you may use builtins.unsafeGetAttrPos for this
