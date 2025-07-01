From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Tue, 01 Jul 2025 14:07:18 +0000
Message-ID: <356502.c3024199772@nixpkgs.nixlore.dev>
In-Reply-To: <356502@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#issuecomment-3024199772
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs the default change. Raising `oldestSupportedRelease` does not work currently (#421510). Or the CI needs to be changed to allow the evaluation warning. I'm not sure of the current state of home-manager and nix-darwin in this regard :)
