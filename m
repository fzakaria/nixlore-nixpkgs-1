From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 18:21:45 +0000
Message-ID: <328280.c2239861522@nixpkgs.nixlore.dev>
In-Reply-To: <328280@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#issuecomment-2239861522
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed to remove `type -P`, as per @tie's suggestion. Thanks!
