From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_galaxy-buds-client_4.5.4_=E2=86=92_5.1.0?=
Date: Mon, 29 Apr 2024 10:56:42 +0000
Message-ID: <306670.c2082421368@nixpkgs.nixlore.dev>
In-Reply-To: <306670@nixpkgs.nixlore.dev>
References: <306670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306670#issuecomment-2082421368
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the second `substituteInPlace` is a valid change considering how it creates another issue that we were not expecting.

Also, somehow the [flatpak package](https://github.com/flathub/me.timschneeberger.GalaxyBudsClient) is being built with only with the `AvaloniaVersion` patch.
