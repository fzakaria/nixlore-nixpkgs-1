From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-tauri package can not be used to build appimages for tauri apps
Date: Thu, 03 Oct 2024 18:29:16 +0000
Message-ID: <295720.c2392061211@nixpkgs.nixlore.dev>
In-Reply-To: <295720@nixpkgs.nixlore.dev>
References: <295720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295720#issuecomment-2392061211
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by the pr below, cargo-tauri doesn't require anymore glibc: https://github.com/NixOS/nixpkgs/pull/335751
