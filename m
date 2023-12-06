From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Wed, 06 Dec 2023 13:43:25 +0000
Message-ID: <269358.r1767600855@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#pullrequestreview-1767600855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Weird, the issue I observed was because the `nixpkgs-review` shell injected many Python3.10 paths to `$PYTHONPATH` and these in turn created import issues with `linien-gui` that uses Python3.11.

GUI seems to be functional, so this should be almost good to go. See the last code suggestion I gave.
