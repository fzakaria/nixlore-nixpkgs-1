From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Sat, 02 Dec 2023 01:54:41 +0000
Message-ID: <271461.c1836990378@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-1836990378
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunately, the answer is to stop using ozone wayland, i.e. remove the envvar NIXOS_OZONE_WL from your config

@eclairevoyant Thanks! It works! I will close the issue.
