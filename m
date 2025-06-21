From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.14.3 -> 2.14.4-unstable-06-20
Date: Sat, 21 Jun 2025 07:30:19 +0000
Message-ID: <418280.c2993413170@nixpkgs.nixlore.dev>
In-Reply-To: <418280@nixpkgs.nixlore.dev>
References: <418280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418280#issuecomment-2993413170
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, but you have to check if the removal of http support breaks `mysql-workbench`. I'd remove the `enableHttp` flag and always build with the ABI stub.
