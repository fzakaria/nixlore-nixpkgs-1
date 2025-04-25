From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] share-preview: 0.5.0 -> 1.0.0
Date: Fri, 25 Apr 2025 02:52:18 +0000
Message-ID: <399919.c2829261290@nixpkgs.nixlore.dev>
In-Reply-To: <399919@nixpkgs.nixlore.dev>
References: <399919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399919#issuecomment-2829261290
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Already looked into that, the [libadwaita version hasn't changed in 4 years](https://github.com/rafaelmardojai/share-preview/blame/master/meson.build) so it's probably not that.

[It has in it's Rust deps](https://github.com/rafaelmardojai/share-preview/blob/519d15fedb035afc831ac9e86e2186d16fabe7c7/Cargo.toml#L8). We'll need to wait on v1.7 in https://github.com/NixOS/nixpkgs/pull/386514
