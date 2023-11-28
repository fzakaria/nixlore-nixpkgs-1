From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Tue, 28 Nov 2023 22:44:54 +0000
Message-ID: <269983.c1830877066@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1830877066
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a change in semantics, which should maybe be documented.

Previously every switch executed this, whereas now, it requires a changed to tmpfiles.d.
