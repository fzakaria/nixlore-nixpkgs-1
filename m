From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible_2_15: drop, ansible: 2.17.5 -> 2.17.6
Date: Mon, 18 Nov 2024 16:07:52 +0000
Message-ID: <354258.c2483481925@nixpkgs.nixlore.dev>
In-Reply-To: <354258@nixpkgs.nixlore.dev>
References: <354258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354258#issuecomment-2483481925
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible-runner test seems to be flaky

@ofborg build python311Packages.ansible-runner python312Packages.ansible-runner
