From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.17 -> 8.20
Date: Sat, 18 Nov 2023 15:54:16 +0000
Message-ID: <263014.c1817543756@nixpkgs.nixlore.dev>
In-Reply-To: <263014@nixpkgs.nixlore.dev>
References: <263014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263014#issuecomment-1817543756
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a commit to mark the minimal packages broken on Darwin since they need MinGW. It’s a waste of time trying to build them, and we’re in ZHF anyway.
