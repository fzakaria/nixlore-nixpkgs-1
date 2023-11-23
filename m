From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Thu, 23 Nov 2023 06:21:31 +0000
Message-ID: <269345.r1745763444@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#pullrequestreview-1745763444
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now after testing both chromium and element-desktop, I can say that this seems to properly solve the problem so far. I'll try testing one of the other chromium-based derivations, but LGTM.

edit: Actually I guess Electron is the only thing that explicitly does `chromium.override`. So yeah. LGTM!

Reviewed-by: jchv <jchv@users.noreply.github.com>
