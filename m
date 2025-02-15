From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-cloudwatch-agent: condense module options
Date: Sat, 15 Feb 2025 22:20:20 +0000
Message-ID: <379716.c2661127687@nixpkgs.nixlore.dev>
In-Reply-To: <379716@nixpkgs.nixlore.dev>
References: <379716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379716#issuecomment-2661127687
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the title change is breaking the OfBorg checks since it's trying to instantiate `nixos/amazon-cloudwatch-agent` instead of `amazon-cloudwatch-agent`?

https://github.com/NixOS/nixpkgs/pull/379716/checks?check_run_id=37282886011

https://logs.ofborg.org/?key=nixos/nixpkgs.379716&attempt_id=c7264613-5a37-41b8-99a1-12a54d7a7aae
