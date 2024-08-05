From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 15:20:36 +0000
Message-ID: <332495.c2269330907@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269330907
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've edited the log: it is more clear that the issue is in building vendored ffmpeg. So if building with system ffmpeg fails, I guess we could try to patch the vendored one 😅
