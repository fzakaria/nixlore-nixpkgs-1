From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.2.13 -> 1.3.0
Date: Mon, 15 Jan 2024 21:08:04 +0000
Message-ID: <281155.c1892766128@nixpkgs.nixlore.dev>
In-Reply-To: <281155@nixpkgs.nixlore.dev>
References: <281155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281155#issuecomment-1892766128
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btop 1.3 supports building with clang, but previous versions didn’t, which is probably why 1.2.13 started failing to build after https://github.com/NixOS/nixpkgs/commit/c8cadde6999b25e0fd1aac2a7abf450c97fbe277 was merged.

I was going to request changing it to build with clang on Darwin, but it seems that’s already the case now. If 1.3 does work, and it seems it does, that’s great!
