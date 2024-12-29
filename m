From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: 1.0.3 -> 1.0.4
Date: Sun, 29 Dec 2024 20:22:53 +0000
Message-ID: <358972.r2525001709@nixpkgs.nixlore.dev>
In-Reply-To: <358972@nixpkgs.nixlore.dev>
References: <358972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358972#pullrequestreview-2525001709
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails to build:
```

CMake Error at /nix/store/gjbd4dvxahrhpazz0mf005jqfhcd650d-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by "boost_math_c99"
  (requested version 1.86.0) with any of the following names:

    boost_math_c99Config.cmake
    boost_math_c99-config.cmake
````
