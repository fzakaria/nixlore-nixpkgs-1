From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 01:13:57 +0000
Message-ID: <332505.r2226520331@nixpkgs.nixlore.dev>
In-Reply-To: <332505@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#pullrequestreview-2226520331
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can update the commit hash automatically when updating the rest of the package by taking this approach.[^1]

Also: Could you please format this using `pkgs.nixfmt-rfc-style` to fix [this failed CI check](https://github.com/NixOS/nixpkgs/actions/runs/10264285065/job/28397972025?pr=332505)?

[^1]: Here's some other examples of where this pattern has been used: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%24out%2FCOMMIT&type=code
