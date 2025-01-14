From: "yfyf" <yfyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] qt6.qtwebengine missing opus codecs
Date: Tue, 14 Jan 2025 08:12:42 +0000
Message-ID: <363604.c2589271835@nixpkgs.nixlore.dev>
In-Reply-To: <363604@nixpkgs.nixlore.dev>
References: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604#issuecomment-2589271835
X-GitHub-Login: yfyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems Gentoo also went with `DQT_FEATURE_webengine_system_ffmpeg=OFF` for 6.8.1 due to mp3 and opus codec issues, see here: https://github.com/gentoo-mirror/gentoo/commit/e88e45ddf6fa0ea0d04376325f6f837b67ff7a2d
