From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Tue, 21 Jan 2025 23:19:23 +0000
Message-ID: <375656.c2605938345@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2605938345
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst 
I want to ask your opinion :)
This builds and the packages work for me,
but the /bin contains bash scripts launching the binaries
and they point to the wrong path.

So what I get after build is 
nix_store_path/bin/ **bash scripts pointing to /var/lib/softether/...** wrong path
nix_store_path/var/lib/softether/... where they actually are

Should that be changed in this pr?
