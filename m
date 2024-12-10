From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Tue, 10 Dec 2024 05:08:46 +0000
Message-ID: <362118.c2530411505@nixpkgs.nixlore.dev>
In-Reply-To: <362118@nixpkgs.nixlore.dev>
References: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118#issuecomment-2530411505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. At least setting the option without re-logging in appears to work for me on GNOME Wayland session (both autorepeat and no unexpected case locking). Could you please verify the value of the dconf key after re-login? What does `localectl` say?
