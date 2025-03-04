From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.6.3 -> 0.6.4
Date: Tue, 04 Mar 2025 11:12:27 +0000
Message-ID: <386978.c2697148487@nixpkgs.nixlore.dev>
In-Reply-To: <386978@nixpkgs.nixlore.dev>
References: <386978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386978#issuecomment-2697148487
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM - But given the amount of rebuild, I guess this should target `staging` branch ?

It's due to home-assistant's tests, without them, rebuild isn't big. (https://github.com/NixOS/nixpkgs/pull/384960#issuecomment-2681321030)
