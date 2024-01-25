From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager isn't started automatically
Date: Thu, 25 Jan 2024 10:30:37 +0000
Message-ID: <283717.c1909857071@nixpkgs.nixlore.dev>
In-Reply-To: <283717@nixpkgs.nixlore.dev>
References: <283717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283717#issuecomment-1909857071
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. We will look into this; this is not intended behaviour and suggests some service dependencies of network manager are borked and likely have been for years.
