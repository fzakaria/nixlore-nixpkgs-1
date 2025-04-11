From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Fri, 11 Apr 2025 20:48:12 +0000
Message-ID: <360897.c2797984233@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-2797984233
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wxWidgets/wxWidgets/pull/23633
for `wxwidgets`, it seems it can build against `webkitgtk_4_1` which depends on `libsoup_3`
with https://github.com/NixOS/nixpkgs/pull/395063 that'd be almost all users of `libsoup_2_4`, no?
