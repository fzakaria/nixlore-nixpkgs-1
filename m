From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 24 Nov 2023 00:25:22 +0000
Message-ID: <269032.c1825018440@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032#issuecomment-1825018440
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found the culprit: my dconf experimental settings, I don't know which one, I deleted both. `org/gnome/mutter/experimental-features = [ "scale-monitor-framebuffer" "rt-scheduler" ]`

My guess would be the `rt-scheduler` option because mutter now has a realtime KMS thread, so maybe the they conflict now 🤷.
