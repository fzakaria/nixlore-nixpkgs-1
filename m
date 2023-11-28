From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fiber: unstable-2023-02-28 -> 3.7.0
Date: Tue, 28 Nov 2023 12:42:37 +0000
Message-ID: <268060.c1829767870@nixpkgs.nixlore.dev>
In-Reply-To: <268060@nixpkgs.nixlore.dev>
References: <268060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268060#issuecomment-1829767870
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative would be to add a patch to fix the test. It seems that the memory layout changed in OCaml 5.1 causing this test, which is counting some bytes, to have slightly altered values.
