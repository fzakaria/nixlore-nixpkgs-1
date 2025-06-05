From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.2.2 -> 7.3
Date: Thu, 05 Jun 2025 15:18:32 +0000
Message-ID: <414175.c2944960822@nixpkgs.nixlore.dev>
In-Reply-To: <414175@nixpkgs.nixlore.dev>
References: <414175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414175#issuecomment-2944960822
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 4 packages failed to build:
>
>    python312Packages.robotframework-databaselibrary
>    python312Packages.robotframework-databaselibrary.dist
>    python313Packages.robotframework-databaselibrary
>    python313Packages.robotframework-databaselibrary.dist

Those are not regressions due to this PR. A fix for that package is here: https://github.com/NixOS/nixpkgs/pull/414258.
