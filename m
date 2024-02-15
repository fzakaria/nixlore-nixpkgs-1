From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix impurity without sandbox
Date: Thu, 15 Feb 2024 08:32:01 +0000
Message-ID: <288972.c1945590709@nixpkgs.nixlore.dev>
In-Reply-To: <288972@nixpkgs.nixlore.dev>
References: <288972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288972#issuecomment-1945590709
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this make it more difficult to use `cmake` as a build tool on non-NixOS systems?
Afaik `CMAKE_INSTALL_LIBDIR` is passed explicitly by `cmakeConfigurePhase`, so the default shouldn't be an issue for derivations.
