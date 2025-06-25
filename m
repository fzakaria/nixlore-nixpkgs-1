From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Add appdirs to propagatedBuildInputs
Date: Wed, 25 Jun 2025 01:00:40 +0000
Message-ID: <412129.c3002274254@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129#issuecomment-3002274254
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had to debug this. To be precise, this happens when building qmk_firmware <= [0.26.9](https://github.com/qmk/qmk_firmware/blob/0.26.9/requirements.txt). (compare [0.26.10](https://github.com/qmk/qmk_firmware/blob/0.26.10/requirements.txt))

Given that the [zsa fork](https://github.com/zsa/qmk_firmware) of qmk_firmware still uses 0.24 by default, this is going to affect a fair number of people.
