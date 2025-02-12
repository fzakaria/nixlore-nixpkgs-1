From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: don't check aeson
Date: Wed, 12 Feb 2025 19:18:12 +0000
Message-ID: <378618.c2654635994@nixpkgs.nixlore.dev>
In-Reply-To: <378618@nixpkgs.nixlore.dev>
References: <378618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378618#issuecomment-2654635994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the test suite would be ideal, but I suspect providing nothunks in the correct versions would mean downgrading it globally since e.g. unordered-containers depends on nothunks which in turn is needed by aeson. I'm not sure what cabal will do actually if we disable the inconsistent dependency check when building a test suite with such a package…
