From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Mon, 08 Apr 2024 07:17:48 +0000
Message-ID: <302495.r1985606150@nixpkgs.nixlore.dev>
In-Reply-To: <302495@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#pullrequestreview-1985606150
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please move to `pkgs/by-name`. Other directories needs top-level reference or package sets reference.
2. Looks like you are contributing for the first time. Please add your name to `maintainers-maintainer-list.nix` following its examples.
3. It's recommended to leave some blank lines between attributes to improve readability. You can refer to how other packages do it.
