From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 10:40:17 +0000
Message-ID: <289934.c1953931614@nixpkgs.nixlore.dev>
In-Reply-To: <289934@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#issuecomment-1953931614
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! One possible improvement would be to use a [RFC42-style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md?rgh-link-date=2024-02-20T10%3A07%3A19Z) settings attribute to allow users to adapt additional config options, such as the notification URLS in [AnalogJ/scrutiny@`master`/example.scrutiny.yaml](https://github.com/AnalogJ/scrutiny/blob/master/example.scrutiny.yaml?rgh-link-date=2024-02-20T10%3A07%3A19Z)

Nice idea! I've implemented this in the latest commit!
