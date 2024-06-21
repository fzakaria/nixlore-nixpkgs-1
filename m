From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny: 3.1.0 -> 3.2.0
Date: Fri, 21 Jun 2024 11:51:16 +0000
Message-ID: <267754.c2182603976@nixpkgs.nixlore.dev>
In-Reply-To: <267754@nixpkgs.nixlore.dev>
References: <267754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-2182603976
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `cinny` can be [built just fine](https://github.com/NixOS/nixpkgs/pull/267754/checks?check_run_id=26510185987) by Ofborg, but `cinny-desktop` [errors out](https://logs.ofborg.org/?key=nixos/nixpkgs.267754&attempt_id=cc30ac58-fbdb-40e7-babb-ecb7485c2093) due to cargo.lock not matching, it is fetching 3.2.1's cargo.lock for some reason.

Can we update cinny-desktop to 3.2.1 here?
