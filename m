From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] zulip: build package from source
Date: Fri, 06 Dec 2024 17:45:41 +0000
Message-ID: <362394.r2485520480@nixpkgs.nixlore.dev>
In-Reply-To: <362394@nixpkgs.nixlore.dev>
References: <362394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362394#pullrequestreview-2485520480
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please cherry-pick 2160e7db923d9ded9787975891de5dfd07192961 instead, it is recommended to cherry-pick exactly the same changes, else issues may arise during future auto backports. I would suggest you leave the wayland-ime and env change as it is.

https://github.com/NixOS/nixpkgs/actions/runs/12203255621/job/34045797277?pr=362394
