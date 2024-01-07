From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: change upstream to uber-go fork
Date: Sun, 07 Jan 2024 16:08:35 +0000
Message-ID: <277625.c1880100364@nixpkgs.nixlore.dev>
In-Reply-To: <277625@nixpkgs.nixlore.dev>
References: <277625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277625#issuecomment-1880100364
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's due to evcc still referencing the previous upstream: https://github.com/evcc-io/evcc/blob/a55ce941c7df026cadb25fc750501bdb58dcb0a0/tools.go#L7. Sadly nixpkgs-review wouldn't be able to catch this as it's a FOD.
