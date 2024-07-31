From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom: checks are flakey
Date: Wed, 31 Jul 2024 18:57:21 +0000
Message-ID: <328140.c2261200400@nixpkgs.nixlore.dev>
In-Reply-To: <328140@nixpkgs.nixlore.dev>
References: <328140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328140#issuecomment-2261200400
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's always the `test_udev_rules.py`. Maybe we should just disable that test.
