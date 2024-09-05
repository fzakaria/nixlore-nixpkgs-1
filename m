From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: remove changefinder
Date: Thu, 05 Sep 2024 15:12:41 +0000
Message-ID: <339803.c2331978143@nixpkgs.nixlore.dev>
In-Reply-To: <339803@nixpkgs.nixlore.dev>
References: <339803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339803#issuecomment-2331978143
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the package be removed from nixpkgs entirely? Netdata module is the [only place it's used in](https://github.com/search?q=language%3Anix+changefinder&type=code), and the source code hasn't been updated for [7+ years](https://github.com/shunsukeaihara/changefinder/commits/master/).
