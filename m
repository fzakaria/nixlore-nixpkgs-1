From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Sun, 22 Nov 2026 10:55:16 +0000
Message-ID: <276884.c7078102379@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-7078102379
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User patches would be handy to test if pending https://chromium-review.googlesource.com/c/chromium/src/+/8847181 `chromium` patch fixes breakage exposed by a recent `mesa` change: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16942#note_3801072
