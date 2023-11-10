From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: 0.28.0 -> 0.28.1
Date: Fri, 10 Nov 2023 01:18:40 +0000
Message-ID: <266341.c1804925567@nixpkgs.nixlore.dev>
In-Reply-To: <266341@nixpkgs.nixlore.dev>
References: <266341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266341#issuecomment-1804925567
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `x86_64-linux`, I can reproduce the issue for (at least) `photoqt`.
The build works if you replace the string `exiv2lib` with `exiv2` in `CMakeLists.txt`.
