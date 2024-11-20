From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Wed, 20 Nov 2024 18:22:17 +0000
Message-ID: <357156.c2489272303@nixpkgs.nixlore.dev>
In-Reply-To: <357156@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#issuecomment-2489272303
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might however be an upstream issue expecting some x11 clipboard that just isn't available in tty

Seems to be the exact case. Thanks for finding this! I've opened https://github.com/kardwen/passepartui/issues/6 with some more details I found
