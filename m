From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add publish and web tests
Date: Sat, 09 Mar 2024 17:49:26 +0000
Message-ID: <294070.c1986929455@nixpkgs.nixlore.dev>
In-Reply-To: <294070@nixpkgs.nixlore.dev>
References: <294070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294070#issuecomment-1986929455
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I misunderstood.  It's failing on hydra due to output size (#294543).  I'll have a look at that.  The `crossgen2` error is probably unrelated, but worrying.
