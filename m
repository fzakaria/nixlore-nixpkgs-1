From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 1.64.8 -> 2.0.0
Date: Mon, 24 Mar 2025 14:22:02 +0000
Message-ID: <392715.c2748303677@nixpkgs.nixlore.dev>
In-Reply-To: <392715@nixpkgs.nixlore.dev>
References: <392715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392715#issuecomment-2748303677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can change it to an empty string and then build the package and the error message will give you the correct hash. You can try that locally and you should get the same hash as the other PR.

nixpkgs-review is really useful when there are more peer dependencies which might break due to the update.
