From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: IM is broken on specific DE
Date: Fri, 12 Apr 2024 07:08:43 +0000
Message-ID: <303295.c2051138181@nixpkgs.nixlore.dev>
In-Reply-To: <303295@nixpkgs.nixlore.dev>
References: <303295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303295#issuecomment-2051138181
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to mention, QT application may have display issue in Wayland or only in Hyrpland (m version is v0.37.1) when scale of the monitor is not 1 or other integer numbers. Specially, wechat-uos have illegible non-antialiasing texts when my monitor scale is 1.25
