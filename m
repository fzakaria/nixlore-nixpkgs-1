From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 134.0.1-1 -> 135.0-1
Date: Mon, 17 Feb 2025 10:57:57 +0000
Message-ID: <381570.c2662757543@nixpkgs.nixlore.dev>
In-Reply-To: <381570@nixpkgs.nixlore.dev>
References: <381570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381570#issuecomment-2662757543
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Seems like](https://github.com/hyperium/http/issues/207#issuecomment-394109665) `x86_64-linux` and `aarch64-linux` are running out of memory [(signal: 9, SIGKILL: kill)](https://github.com/donovanglover/nixpkgs-review-gha/actions/runs/13359864167/job/37307778480#step:6:4627). Should be good to go since `x86_64-linux` builds in ofborg
