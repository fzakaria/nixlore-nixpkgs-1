From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 21:28:03 +0000
Message-ID: <288644.rc1490088774@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489977645@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489977645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1490088774
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/ZLUDA-cargo.lock.patch b/pkgs/by-name/zl/zluta/ZLUDA-cargo.lock.patch

that's what `cargoPatches` takes as an input, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#building-a-crate-with-an-absent-or-out-of-date-cargolock-file-building-a-crate-with-an-absent-or-out-of-date-cargolock-file
