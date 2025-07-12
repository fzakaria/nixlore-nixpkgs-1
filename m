From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Sat, 12 Jul 2025 08:54:08 +0000
Message-ID: <423662.c3064960124@nixpkgs.nixlore.dev>
In-Reply-To: <423662@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3064960124
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Television expects the tests to be run in debug mode and the regular /target directory structure: https://github.com/alexpasmantier/television/blob/4e90a357e86048ae352896ecc5c9552ca83a5e98/tests/common/mod.rs#L308

(https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#tests-relying-on-the-structure-of-the-target-directory-tests-relying-on-the-structure-of-the-target-directory)
