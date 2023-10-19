From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6: 6.0.414 -> 6.0.416, dotnet-sdk: 7.0.401 -> 7.0.403, dotnet-sdk_8: 8.0.100-rc.1.23455.8 -> 8.0.100-rc.2.23502.2
Date: Thu, 19 Oct 2023 19:23:02 +0000
Message-ID: <261689.r1688493373@nixpkgs.nixlore.dev>
In-Reply-To: <261689@nixpkgs.nixlore.dev>
References: <261689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261689#pullrequestreview-1688493373
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Ofborg failures are because of a broken `dotnet-sdk_8.tests.smoke-test` (the _6 and _7 versions work), but it was already broken on master.

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>
