From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.28.3 -> 3.29.0
Date: Sat, 20 Apr 2024 14:26:27 +0000
Message-ID: <298979.c2067690649@nixpkgs.nixlore.dev>
In-Reply-To: <298979@nixpkgs.nixlore.dev>
References: <298979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298979#issuecomment-2067690649
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig this is probably a CMake issue, since they are not supposed to break compatibility unless the minimum version specified at the root CMakeLists has changed. I would try to report this issue upstream
