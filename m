From: "NikodemMarek" <NikodemMarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: init at 1.4.14
Date: Fri, 30 Aug 2024 19:19:43 +0000
Message-ID: <335359.c2322198098@nixpkgs.nixlore.dev>
In-Reply-To: <335359@nixpkgs.nixlore.dev>
References: <335359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335359#issuecomment-2322198098
X-GitHub-Login: NikodemMarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered an isuue `> go: go.mod requires go >= 1.22.5 (running go 1.22.3; GOTOOLCHAIN=local)`
fixed by changing `buildGoModule` to `buildGo123Module`
