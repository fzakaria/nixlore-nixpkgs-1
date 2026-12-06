From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sun, 06 Dec 2026 00:03:43 +0000
Message-ID: <595331.c7448049407@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7448049407
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206000343.EKA19xjHcTdgKdbYJh4MzpdgI_-sAc5-TF85MuGrZQw@z>

Oh and re the tdesktop situation specifically, the forks would generally lag behind, so we'd have to maintain separate override for all of them too, while a single Cargo.lock thus a single cargoHash per fork would be easier.
