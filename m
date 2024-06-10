From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.memprof-limits: init at 0.2.1
Date: Mon, 10 Jun 2024 19:37:09 +0000
Message-ID: <318800.c2159147602@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800#issuecomment-2159147602
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the commit touching buildDunePackage (I'll handle that in another PR) and updated the version check. I am using versionOlder and the arguments should be in the correct order this time.
