From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Sat, 10 Jan 2026 19:49:02 +0000
Message-ID: <420063.c3733434997@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063#issuecomment-3733434997
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main hesitation is that this will break ABI compatibility with existing `i686-linux` binaries, and legacy proprietary binaries are pretty much the entire reason we support the platform at all. Debian did this for all 32‐bit architectures except i686 for that reason, but of course we don’t really care about non‐x86 32‐bit architectures in Nixpkgs. IIRC @K900 did run Steam successfully even with this stack applied, though, so maybe it would be fine to do.

I probably won’t have the time to pursue this myself, but I’d be happy for someone else to take over and write the world’s greatest commit message :)
