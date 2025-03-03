From: "fallmake" <fallmake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-desktopeditors: fails to launch with `GLib-CRITICAL`
Date: Mon, 03 Mar 2025 21:55:40 +0000
Message-ID: <385406.c2695650845@nixpkgs.nixlore.dev>
In-Reply-To: <385406@nixpkgs.nixlore.dev>
References: <385406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385406#issuecomment-2695650845
X-GitHub-Login: fallmake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error in 8.3. Logs show segfault. Looks like upstream issue https://github.com/ONLYOFFICE/DesktopEditors/issues/1792 fixed in latest release 8.3.1.
