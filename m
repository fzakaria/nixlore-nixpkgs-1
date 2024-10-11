From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.8.2 -> 3.8.3
Date: Fri, 11 Oct 2024 18:59:30 +0000
Message-ID: <347541.c2407971350@nixpkgs.nixlore.dev>
In-Reply-To: <347541@nixpkgs.nixlore.dev>
References: <347541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347541#issuecomment-2407971350
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.gnome.at-spi2-core.enable = true;` and rebooting fixed it. Thanks.
