From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Drive debug messages and fails to load on startup
Date: Tue, 18 Jun 2024 02:08:05 +0000
Message-ID: <318399.c2174781722@nixpkgs.nixlore.dev>
In-Reply-To: <318399@nixpkgs.nixlore.dev>
References: <318399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318399#issuecomment-2174781722
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my fellow Synologists, try ‘QT_STYLE_OVERRIDE=Fusion QT_QPA_PLATFORM=xcb synology-drive autostart’ for your startup command. That worked for me.
