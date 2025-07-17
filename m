From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.133.0 -> 1.134.0
Date: Thu, 17 Jul 2025 15:29:16 +0000
Message-ID: <425448.c3084510691@nixpkgs.nixlore.dev>
In-Reply-To: <425448@nixpkgs.nixlore.dev>
References: <425448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425448#issuecomment-3084510691
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the optional user-search feature needs to be updated

If I am reading https://github.com/element-hq/synapse/pull/18553/files#diff-74eb46d64310c0817ed15b2389cf81183c18cdebbaa256a4198057855ecf14d7 correctly, just removing it should be sufficient as it's always present in the Cargo.toml
