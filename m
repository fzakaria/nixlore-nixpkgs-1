From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fmt=5F9:_add_patch_for_Clang_=E2=89=A5_18?=
Date: Tue, 12 Nov 2024 02:51:13 +0000
Message-ID: <355327.r2428476847@nixpkgs.nixlore.dev>
In-Reply-To: <355327@nixpkgs.nixlore.dev>
References: <355327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355327#pullrequestreview-2428476847
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

patch just modifies tests so seems fine. i am a little curious if there are still issues with the library regarding using std::char_traits and a type that is not char or `charX_t` but perhaps the library doesn't utilize the unsupported types.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
