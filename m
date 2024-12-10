From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.5.6 -> 0.5.7
Date: Tue, 10 Dec 2024 10:51:01 +0000
Message-ID: <362808.c2531216879@nixpkgs.nixlore.dev>
In-Reply-To: <362808@nixpkgs.nixlore.dev>
References: <362808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362808#issuecomment-2531216879
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Home Assistant tests are very lightweight. They won't overload Hydra.

Ok good to know. staging people recommended targetting `staging` at the time. Testing was painful because I was using the US-based ARM builder and it took several hourse because of the transfer times.
