From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-beam: 2.61.0 -> 2.62.0
Date: Thu, 06 Feb 2025 08:25:31 +0000
Message-ID: <379201.r2597968995@nixpkgs.nixlore.dev>
In-Reply-To: <379201@nixpkgs.nixlore.dev>
References: <379201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379201#pullrequestreview-2597968995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There was the `staging-next` merge in the meantime.
I was able to adapt the PR and `apache-beam` now builds fine on all four platforms.
Python 3.13 cannot be tested as some dependencies are broken there.

Thank you @apraga for dealing with this package !

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
