From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Fri, 12 Jul 2024 07:29:36 +0000
Message-ID: <323788.c2224992489@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2224992489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, feel free to make a proposal and PR. As long as it is seamless for plotly-rs users, all good from my side. Maybe have the env var `KALEIDO_PATH` set to `~/.config/kaleido` as default and change it for other situations as needed. I am sure we can find a solution.

Ok, I will try to have a look but can't promise anything.
If the feature is made optional (`--feature plotly`) in `mistral-rs` it could work out for us. cc @EricLBuehler
