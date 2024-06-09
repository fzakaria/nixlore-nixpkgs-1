From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sun, 09 Jun 2024 13:52:07 +0000
Message-ID: <316005.c2156615473@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156615473
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: looks like `QT_QPA_PLATFORM = "wayland;xcb"` only registers after a reboot. So that part is working, but now I have a new error that I'm not sure how to solve: `Cannot mix incompatible Qt library (6.7.1) with this library (6.7.0)`
