From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fiber: unstable-2023-02-28 -> 3.7.0
Date: Mon, 27 Nov 2023 11:22:55 +0000
Message-ID: <268060.c1827642856@nixpkgs.nixlore.dev>
In-Reply-To: <268060@nixpkgs.nixlore.dev>
References: <268060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268060#issuecomment-1827642856
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure why these thests fail, but most likely it is tk do with OCaml 5.1.  I would just disable running the tests on versions later than 4.14. cc @rgrinberg so he knows about this issue too.
