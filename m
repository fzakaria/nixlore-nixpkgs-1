From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: fix build failure
Date: Thu, 22 May 2025 18:24:27 +0000
Message-ID: <407835.c2902181410@nixpkgs.nixlore.dev>
In-Reply-To: <407835@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835#issuecomment-2902181410
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope this can be backported to 24.11

You'll have to manually do that -- the auto-backport failed. Also note that it needs to target staging-24.11 due to rebuild count.
