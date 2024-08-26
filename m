From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Mon, 26 Aug 2024 11:28:08 +0000
Message-ID: <336901.c2309979461@nixpkgs.nixlore.dev>
In-Reply-To: <336901@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#issuecomment-2309979461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is recommended against in the Python documentation because it can result in conflicting versions, but it seems to be the only approach that lets us continue to run the encryption‐related tests when the functionality is going to be exercised without weird hacks.

We want to do that and it should now be catched by our hooks in case we mix things.

Also test dependencies don't mix with the normal ones so that should be even less of an issue.
