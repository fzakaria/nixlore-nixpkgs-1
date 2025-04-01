From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 01 Apr 2025 13:28:56 +0000
Message-ID: <395169.c2769367144@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2769367144
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to report that I have no macOS system at my disposal where to try this, ~~but I have one comment: AFAIK, the `-pgtk` variant of Emacs is to be used *exclusively* on Wayland, and macOS provides an X11 environment, so unless I'm mistaken, it should not be used there~~.

EDIT: apparently, the PureGTK (`-pgtk`) flavor supports macOS besides Wayland.
