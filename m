From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 10:07:19 +0000
Message-ID: <289934.r1890026984@nixpkgs.nixlore.dev>
In-Reply-To: <289934@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#pullrequestreview-1890026984
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! One possible improvement would be to use a [RFC42-style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) settings attribute to allow users to adapt additional config options, such as the notification URLS in https://github.com/AnalogJ/scrutiny/blob/master/example.scrutiny.yaml

Reviewed-by: phaer <phaer@users.noreply.github.com>
