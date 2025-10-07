From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Tue, 07 Oct 2025 16:24:25 +0000
Message-ID: <410404.c3377644946@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-3377644946
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing as the above comment, installing `pkgs.firefox-bin` through home-manager causes a signing-related crash.

Installing `pkgs.firefox-bin-unwrapped` works (and 1Password works).
