From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: add option to enable dbus-based tools (gpio-manager + gpiocli)
Date: Tue, 13 Jan 2026 17:32:26 +0000
Message-ID: <425547.r3657005453@nixpkgs.nixlore.dev>
In-Reply-To: <425547@nixpkgs.nixlore.dev>
References: <425547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425547#pullrequestreview-3657005453
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The closure size increases from 52.7 MiB to 78.54 MIB so that's a noticeable change. Still I think it's better to enable it by default.
