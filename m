From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyarrow
Date: Sat, 02 Mar 2024 17:42:04 +0000
Message-ID: <292832.c1974861877@nixpkgs.nixlore.dev>
In-Reply-To: <292832@nixpkgs.nixlore.dev>
References: <292832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292832#issuecomment-1974861877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can patch https://github.com/apache/arrow/blob/main/cpp/cmake_modules/FindPython3Alt.cmake#L70 to use https://github.com/apache/arrow/blob/main/python/setup.py#L29

Also the linked issue at https://github.com/apache/arrow/blob/main/cpp/cmake_modules/FindPython3Alt.cmake#L68C4-L68C55 is fixed since 4 years.
