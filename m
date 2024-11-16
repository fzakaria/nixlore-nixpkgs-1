From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: sed -i 's/--replace /--replace-fail /g'
Date: Sat, 16 Nov 2024 11:50:46 +0000
Message-ID: <356120.c2480534863@nixpkgs.nixlore.dev>
In-Reply-To: <356120@nixpkgs.nixlore.dev>
References: <356120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356120#issuecomment-2480534863
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks as though cmake has been changing it's behaviour in this area, it might not be needed anymore.
https://github.com/Kitware/CMake/commit/70f36de1e54e072cc3f241f7d1fe8333aad2296e
