From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangayomi: init at 0.3.55
Date: Thu, 14 Nov 2024 20:43:52 +0000
Message-ID: <286512.c2477374236@nixpkgs.nixlore.dev>
In-Reply-To: <286512@nixpkgs.nixlore.dev>
References: <286512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286512#issuecomment-2477374236
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building the derivation and running the program either as `./result/bin/mangayomi` or `./result/app/mangayomi/mangayomi`, the application launches to a black screen and remains that way.

Oh, looks like https://github.com/NixOS/nixpkgs/pull/345404 broke this, should be simple to fix
