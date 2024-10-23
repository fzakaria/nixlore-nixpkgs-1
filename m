From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 19:55:30 +0000
Message-ID: <350002.r2390105677@nixpkgs.nixlore.dev>
In-Reply-To: <350002@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#pullrequestreview-2390105677
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! I hadn't thought of something like this before

> The related question that still remains is how to package cargo_tauri_2 and how a cargo-tauri_2 vs cargo-tauri_1 split will work inside pkgs/by-name

That's being done in https://github.com/NixOS/nixpkgs/pull/346277, which this will be a major help in (and should now be merged *after* this)
