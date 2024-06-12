From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 14:28:25 +0000
Message-ID: <319304.c2163160820@nixpkgs.nixlore.dev>
In-Reply-To: <319304@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#issuecomment-2163160820
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you remove `litellm` from dependencies and add `extract_msg` and `pydub` explicitly?
https://github.com/open-webui/open-webui/compare/v0.3.2..v0.3.3#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711

Besides this, lgtm.
