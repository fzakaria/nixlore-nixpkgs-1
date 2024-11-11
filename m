From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Mon, 11 Nov 2024 07:54:33 +0000
Message-ID: <347651.c2467460486@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2467460486
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Desktop Entry ID is the .desktop file itself. uwsm will search through all the sessions to find the one provided. A full path can also be passed.

Basename of the file, but [not exactly](https://specifications.freedesktop.org/desktop-entry-spec/latest/file-naming.html#desktop-file-id). In case of applications it can be different from basename if entry file is located in a subdir. But no such rule seem to exist explicitly for `wayland-sessions`, and I doubt it will ever come to subdirs there. ...famous last words.
