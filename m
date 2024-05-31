From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.{lomiri-app-launch,content-hub}: Fix issues with peer spawning & data transfer
Date: Fri, 31 May 2024 22:30:57 +0000
Message-ID: <316255.c2143058501@nixpkgs.nixlore.dev>
In-Reply-To: <316255@nixpkgs.nixlore.dev>
References: <316255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316255#issuecomment-2143058501
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to remove the crutch in the VM test where we need to keep Morph running, but Morph still segfaults when being launched via content-hub. Have yet to debug that further, but the file manager app in #316240 launches fine with this.

@ofborg build nixosTests.lomiri
