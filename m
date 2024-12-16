From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.Perennial: init at unstable-2024-10-17
Date: Mon, 16 Dec 2024 05:42:15 +0000
Message-ID: <349328.r2505196768@nixpkgs.nixlore.dev>
In-Reply-To: <349328@nixpkgs.nixlore.dev>
References: <349328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349328#pullrequestreview-2505196768
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails, even with the other PR merged:
```
make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/algebra/csum.vo] Error 1
make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/base_logic/lib/proph_map.vo] Error 1
Error:
System error: "/nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/algebra/auth.glob: Permission denied"

make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/proofmode/classes.vo] Error 1
make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/algebra/auth.vo] Error 1
Error:
System error: "/nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/base_logic/lib/own.glob: Permission denied"

make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/base_logic/lib/own.vo] Error 1
Error:
System error: "/nix/store/1asr3hk9028xrf3z1kinbaxmgvc1ad6x-coq8.18-stdpp-1.10.0/lib/coq/8.18/user-contrib/stdpp/namespaces.glob: Permission denied"

make: *** [Makefile:59: /nix/store/1asr3hk9028xrf3z1kinbaxmgvc1ad6x-coq8.18-stdpp-1.10.0/lib/coq/8.18/user-contrib/stdpp/namespaces.vo] Error 1
Error:
System error: "/nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/algebra/updates.glob: Permission denied"

make: *** [Makefile:59: /nix/store/71frx85q87jwgdmzbv52crs73lkf8ljg-coq8.18-iris-4.2.0/lib/coq/8.18/user-contrib/iris/algebra/updates.vo] Error 1
```
