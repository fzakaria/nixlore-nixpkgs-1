From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Sun, 04 May 2025 16:49:01 +0000
Message-ID: <271461.c2849310081@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-2849310081
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the answer is to stop using ozone wayland, i.e. remove the envvar NIXOS_OZONE_WL from your config

> Luckily support for a global env var for all electron apps was added in [electron/electron#39792](https://github.com/electron/electron/pull/39792)

[In the wiki](https://wiki.nixos.org/wiki/Wayland#Electron_and_Chromium) it still tells us to add that environment variable. Should that be removed or changed to the new upstream one?
