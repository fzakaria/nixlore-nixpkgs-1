From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Tue, 06 Feb 2024 04:19:02 +0000
Message-ID: <281360.c1928757823@nixpkgs.nixlore.dev>
In-Reply-To: <281360@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#issuecomment-1928757823
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- clash-nyanpasu: 1.4.2 -> 1.4.4
- clash-verge-rev: 1.4.8 -> 1.5.0
- formatted with nixpkgs-fmt (instead of alejandra)
- Using `overrideAttrs` again, because I see quite a lot of packages are using them. 
  (for example, `htop-vim`, `rofi-wayland`, `i3lock-blur`, `picom-*`.)
  https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3A%2F%5Epkgs%5C%2F%2F+overrideAttrs+&type=code
  
(I have no idea why is it automatically requesting piegamesde and Janik-Haag to review...)
