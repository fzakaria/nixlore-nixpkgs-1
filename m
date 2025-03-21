From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: don't force graphical-session.target activation for UWSM sessions
Date: Fri, 21 Mar 2025 10:30:39 +0000
Message-ID: <391801.c2742954926@nixpkgs.nixlore.dev>
In-Reply-To: <391801@nixpkgs.nixlore.dev>
References: <391801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391801#issuecomment-2742954926
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When is this code being executed? If during session startup, then maybe something like this may be tested on being non-empty: `systemctl --user list-units --state=active,activating -ql --plain wayland-wm-env@*.service wayland-wm@*.service`
