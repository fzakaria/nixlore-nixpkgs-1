From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-show-player: init at 0.6.4
Date: Wed, 11 Dec 2024 00:44:28 +0000
Message-ID: <362243.c2533361117@nixpkgs.nixlore.dev>
In-Reply-To: <362243@nixpkgs.nixlore.dev>
References: <362243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362243#issuecomment-2533361117
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build linux-show-player linux-show-player.passthru.tests python312Packages.jack-client python312Packages.jack-client.passthru.tests python312Packages.pyalsa python312Packages.pyalsa.passthru.tests
