From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sat, 15 Nov 2025 22:01:17 +0000
Message-ID: <372135.c3536951838@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3536951838
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question is, whether this should be better applied somewhere "above", like `wrapType2` or `buildFHSEnvBubblewrap`, because this doesn't look like osu specific issue
