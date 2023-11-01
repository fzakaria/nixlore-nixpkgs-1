From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: make KDE File Dialog default on KDE ISO and installation
Date: Wed, 01 Nov 2023 19:40:50 +0000
Message-ID: <264806.c1789548980@nixpkgs.nixlore.dev>
In-Reply-To: <264806@nixpkgs.nixlore.dev>
References: <264806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264806#issuecomment-1789548980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox maintainer here. We're following the upstream default, so no portal support by default, because we're not running in flatpak.

There is a module (`programs.firefox`) and the wrapper (`firefox`) has an `extraPrefs` knob that allows you to declaratively configure that on your setup.
