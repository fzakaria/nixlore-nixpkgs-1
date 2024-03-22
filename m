From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: init at 1.22.0
Date: Fri, 22 Mar 2024 21:33:50 +0000
Message-ID: <298044.c2015961272@nixpkgs.nixlore.dev>
In-Reply-To: <298044@nixpkgs.nixlore.dev>
References: <298044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298044#issuecomment-2015961272
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I don't quite get it. I first assumed some cached FOD output on my side, removed `modRoot` and `goWork`, and added  `/bigtable` , but it came up with the same `vendorHash`, and builds on my machne (x86_64-linux). Does it still fail for you now?
