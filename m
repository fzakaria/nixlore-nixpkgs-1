From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Wed, 06 Nov 2024 22:14:22 +0000
Message-ID: <346277.c2460897385@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2460897385
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflicts have been fixed, `cargo-tauri` was bumped from 2.0.1 -> 2.0.6, `cargo-tauri-1` was bumped from 1.8.0 -> 1.8.1, and both should (hopefully) now build with the new Darwin stdenv (i.e., without the old explicit frameworks)
