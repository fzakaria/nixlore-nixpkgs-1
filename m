From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mautrix-whatsapp: broken config generation
Date: Mon, 22 Sep 2025 14:35:22 +0000
Message-ID: <407670.c3319443036@nixpkgs.nixlore.dev>
In-Reply-To: <407670@nixpkgs.nixlore.dev>
References: <407670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407670#issuecomment-3319443036
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I just found this issue.

The config fix (thanks a lot @Kabbone ) should be backported, since a mautrix-whatsapp package update was backported which broke the module.

See https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3314821789 and the later comments for more details.
