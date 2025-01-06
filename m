From: "yfyf" <yfyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] qt6.qtwebengine missing opus codecs
Date: Mon, 06 Jan 2025 16:16:59 +0000
Message-ID: <363604.c2573442016@nixpkgs.nixlore.dev>
In-Reply-To: <363604@nixpkgs.nixlore.dev>
References: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604#issuecomment-2573442016
X-GitHub-Login: yfyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Hmm, is this really fixed by #361047? I am testing with staging-next-24.11 (commit fe7eff0) and the opus files on http://hpr.dogphilosophy.net/test/ still produce errors on when opened with `qutebrowser`.

The codec regression appears after the Qt upgrade from 6.7.3 to 6.8.0 (NixOS/nixpkgs@d4f7b842c), but it does not seem to be gone on staging.
