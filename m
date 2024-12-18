From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.2 -> 2.3.3
Date: Wed, 18 Dec 2024 14:53:57 +0000
Message-ID: <365211.r2512071564@nixpkgs.nixlore.dev>
In-Reply-To: <365211@nixpkgs.nixlore.dev>
References: <365211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365211#pullrequestreview-2512071564
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested and looks good, thanks!

@khaneliman runtime errors will always happen when running in the environment provided by nixpkgs-review as it somehow messes with python. running the binaries built by it in a clean shell environment works fine

Reviewed-by: 999eagle <999eagle@users.noreply.github.com>
