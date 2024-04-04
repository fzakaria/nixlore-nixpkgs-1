From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgmodeler: add darwin build
Date: Thu, 04 Apr 2024 21:14:29 +0000
Message-ID: <301513.c2038234462@nixpkgs.nixlore.dev>
In-Reply-To: <301513@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513#issuecomment-2038234462
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good from a first glance, but the [Darwin build seems to be failing](https://logs.ofborg.org/?key=nixos/nixpkgs.301513&attempt_id=6f1f5ca1-e2bb-45bc-b6a1-e49c4cb209d7) on Hydra.

I don't know anything about building for Darwin, but the error reads as if there is a `XML_LIB` missing in the qmake flags.
