From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.insightface: clean up dependencies
Date: Wed, 30 Oct 2024 03:17:33 +0000
Message-ID: <349922.c2445744652@nixpkgs.nixlore.dev>
In-Reply-To: <349922@nixpkgs.nixlore.dev>
References: <349922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349922#issuecomment-2445744652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing mxnet from dependencies is being reverted in https://github.com/NixOS/nixpkgs/pull/352155 because this broke the CLI, as witnessed by `python3.pkgs.insightface.passthru.tests`.
