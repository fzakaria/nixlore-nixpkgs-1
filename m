From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.2.5
Date: Wed, 18 Jun 2025 07:57:28 +0000
Message-ID: <404433.c2983114891@nixpkgs.nixlore.dev>
In-Reply-To: <404433@nixpkgs.nixlore.dev>
References: <404433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404433#issuecomment-2983114891
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, out of three packages that depend on go-mockery, this broke two: opencloud and git-team. Reverting.
