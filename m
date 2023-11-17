From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.11.0 -> 1.12.0
Date: Fri, 17 Nov 2023 15:13:09 +0000
Message-ID: <267823.c1816607277@nixpkgs.nixlore.dev>
In-Reply-To: <267823@nixpkgs.nixlore.dev>
References: <267823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267823#issuecomment-1816607277
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the code for detecting desktop environment is here: https://github.com/chromium/chromium/blob/e6e82f7aa64e30d2f34f18aca646572816681b89/base/nix/xdg_util.cc#L86, strange that it does not correctly recognize yours. Could it be some leftover profiles interfering? Like if you had used the `gnome-libsecret` before? Anyway this issue is unlikely to be isolated to mailspring.
