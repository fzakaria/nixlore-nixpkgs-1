From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: fix config.doCheckByDefault being ignored
Date: Sat, 30 Mar 2024 22:51:26 +0000
Message-ID: <300338.c2028488226@nixpkgs.nixlore.dev>
In-Reply-To: <300338@nixpkgs.nixlore.dev>
References: <300338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300338#issuecomment-2028488226
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the intention is indeed to enable check by default unless disabled, in that case the default argument `config.doCheckByDefault` in the parameter list is confusing and should be removed.
