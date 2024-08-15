From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.gradio: 4.40.0 -> 4.41.0
Date: Thu, 15 Aug 2024 06:18:50 +0000
Message-ID: <334719.r2239787246@nixpkgs.nixlore.dev>
In-Reply-To: <334719@nixpkgs.nixlore.dev>
References: <334719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334719#pullrequestreview-2239787246
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add `test_dataset_is_updated` to the `disabledTests` on darwin.
