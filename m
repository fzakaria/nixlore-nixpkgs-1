From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Fri, 30 Aug 2024 09:19:19 +0000
Message-ID: <326932.c2320615938@nixpkgs.nixlore.dev>
In-Reply-To: <326932@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#issuecomment-2320615938
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And 2.31.0 https://github.com/filebrowser/filebrowser/releases/tag/v2.31.0

needs go 1.23 which is not there in nixpkgs unstable yet (the default is go 1.22 and 1.23 is there as "go_1_23"). Will update filebrowser in new PR
