From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 08:39:03 +0000
Message-ID: <355919.c2478238504@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2478238504
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you would need to first apply https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815 and confirm it's still an issue with that patch applies, then cherry-pick my commit on top of it. It should make its way to a future minor or patch release yes.
