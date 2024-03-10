From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.recognize: init at 6.1.1
Date: Sun, 10 Mar 2024 00:31:00 +0000
Message-ID: <293600.c1987024022@nixpkgs.nixlore.dev>
In-Reply-To: <293600@nixpkgs.nixlore.dev>
References: <293600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293600#issuecomment-1987024022
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you configure the nodejs path? See #211631

Same trick as [here](https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1623717615), but it was too hacky so I've decided to remove it again. Would love to join in on an effort to improve the UX for these apps (especially memories and recognize; they seem to be the most hacky), but unless anyone else steps up I'm not sure that'll happen.

We can close this for now, especially given there's already an open issue, but FWIW it does "work" (just not in the usual nix _it just works™_ way ;))
