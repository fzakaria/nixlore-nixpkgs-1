From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Fri, 21 Feb 2025 00:44:04 +0000
Message-ID: <383728.c2673063114@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2673063114
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The correct solution is to wait for ghostty-org/ghostty#4845 (or a similar PR) that adds support for a global configuration file. Until that lands, people can add hacks like this to their personal configuration.

I don't see how this is a "hack". `--config-file` is supported, the settings file is generated almost identically to that of home-manager or how the file in /etc would, and it merges user level options in I assume the same way as the above PR. There should be no functional difference

Is it only because we're *not* writing to /etc?
