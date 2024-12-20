From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/fcitx5: add assertion message
Date: Fri, 20 Dec 2024 17:35:35 +0000
Message-ID: <351646.r2518028898@nixpkgs.nixlore.dev>
In-Reply-To: <351646@nixpkgs.nixlore.dev>
References: <351646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351646#pullrequestreview-2518028898
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test actually fails because fcitx_test.out doesn't exist. So this won't help to debug it.
