From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.duecredit: 0.9.2 -> 0.9.3
Date: Sun, 03 Dec 2023 15:23:55 +0000
Message-ID: <271349.c1837515103@nixpkgs.nixlore.dev>
In-Reply-To: <271349@nixpkgs.nixlore.dev>
References: <271349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271349#issuecomment-1837515103
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release dropped the six dependency

Done, also raised the minimum python version, since importlib-metadata is required on python < 3.8.
