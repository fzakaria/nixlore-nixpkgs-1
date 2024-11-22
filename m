From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ant: introduce `ant.home`, change ant home to $out/share
Date: Fri, 22 Nov 2024 17:50:16 +0000
Message-ID: <358204.c2494421035@nixpkgs.nixlore.dev>
In-Reply-To: <358204@nixpkgs.nixlore.dev>
References: <358204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358204#issuecomment-2494421035
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside: If there are any rebuilds **until the very last commit**, I did something wrong; `${ant.ant_home}` should evaluate to `${ant}/lib/ant` (until said final commit), the same stringy value as used before in some packages.
