From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.8.5 -> 24.8.6
Date: Sat, 24 Aug 2024 13:13:54 +0000
Message-ID: <336920.c2308392121@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920#issuecomment-2308392121
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the error message, one of the variables here is undefined: https://github.com/pbek/QOwnNotes/blob/v24.8.6/src/cmake/FindBotan2.cmake#L43-L45. But there are not cmake related changed between these two releases? And this only manifests on aarch64.
