From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Tue, 28 Nov 2023 16:11:50 +0000
Message-ID: <270432.c1830173703@nixpkgs.nixlore.dev>
In-Reply-To: <270432@nixpkgs.nixlore.dev>
References: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432#issuecomment-1830173703
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I see. Maybe they could be set with `mkDefault` so users or other modules can easily override them?

Reasonable, but empty string and unset do have different meaning regarding these variables. So I think a blanket option to unset then entirely is more desirable.
