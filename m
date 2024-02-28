From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add support for upholds and upheldBy
Date: Wed, 28 Feb 2024 23:04:41 +0000
Message-ID: <287743.c1970065729@nixpkgs.nixlore.dev>
In-Reply-To: <287743@nixpkgs.nixlore.dev>
References: <287743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287743#issuecomment-1970065729
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something missing it turns out. For some reason no matter how I attempt to specify the `upheldBy` option, the `upheldBy` stays as an empty list in the merged configuration, even though setting `requiredBy` or `wantedBy` for the same unit do work. I'm mighty confused by this...
