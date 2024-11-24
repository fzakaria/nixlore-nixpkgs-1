From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] magic-enum: 0.9.6 -> 0.9.7
Date: Sun, 24 Nov 2024 18:47:26 +0000
Message-ID: <355892.c2496167552@nixpkgs.nixlore.dev>
In-Reply-To: <355892@nixpkgs.nixlore.dev>
References: <355892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355892#issuecomment-2496167552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kemai` fails with:
```
-- Configuring done (2.1s)
CMake Error at src/CMakeLists.txt:147 (target_link_libraries):
  Target "Kemai" links to:

    spdlog::spdlog

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.
```
