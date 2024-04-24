From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc-nolibgcc: ADVISORIES part of 2.39-master.patch seems broken
Date: Wed, 24 Apr 2024 05:38:00 +0000
Message-ID: <306437.c2074074057@nixpkgs.nixlore.dev>
In-Reply-To: <306437@nixpkgs.nixlore.dev>
References: <306437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306437#issuecomment-2074074057
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/303868 looks kinda related to me here, which is currently in staging. 
Changes to stdenv should go to staging not master as it will rebuild the world.
