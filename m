From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Tue, 24 Sep 2024 11:08:08 +0000
Message-ID: <342487.c2370955453@nixpkgs.nixlore.dev>
In-Reply-To: <342487@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#issuecomment-2370955453
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342487` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rainfrog

> ld: framework not found SystemConfiguration

Missing the Darwin `SystemConfiguration` framework.
