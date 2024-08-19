From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce `mesonBuildDir`
Date: Mon, 19 Aug 2024 13:47:38 +0000
Message-ID: <335818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335818
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#170697 introduced `cmakeBuildDir`, we want the same thing for Meson for the same reasons.

Beyond the reasons given in that PR there is one additional one:

During local development is is very nice to have multiple dev shells building the project for different platform. For this to work, we need each dev shell / incremental build to by siloed in a separate build directory. If we can specify a separate `cmakeBuildDir` in each dev shell, this becomes more convenient.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335818
