From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Thu, 09 Oct 2025 01:53:45 +0000
Message-ID: <409474.c3383771383@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#issuecomment-3383771383
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 Have you tried importing & opening a PDF file?

In my case, it crashes on both Hyprland and KDE (x86_64-linux) when opening a PDF.

According to the [backtrace](https://pastebin.com/y3XDjvFh), it's happens in `mozilla::dom::HTMLInputElement::StringToDecimal(nsTSubstring<char16_t> const&) ()` in `libxul.so` . Maybe an upstream issue though, since it's a beta version.
