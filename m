From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Sat, 21 Dec 2024 12:31:14 +0000
Message-ID: <323788.c2558106957@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2558106957
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyhow, I came round to this issue and I have changed the implementation which is basically in line with the earlier discussion. Users can now opt in to manually provide the path to the binary as an environment variable, `KALEIDO_PATH` , if static export image features are required. This is currently available on latest `main` and soon will make it into the latest release. This option is explained succinctly in the [Readme](https://github.com/plotly/plotly.rs?tab=readme-ov-file#kaleido-external-dependency)

Thanks a lot @andrei-ng !
