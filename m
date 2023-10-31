From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: various ld_preload tools
Date: Tue, 31 Oct 2023 08:01:08 +0000
Message-ID: <264535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264535
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add various tools from https://github.com/gaul/awesome-ld-preload its open issues, and its open PRs.
I believe I may have found another list at some point but I don't know where it is now.
There are some other tools at https://news.ycombinator.com/item?id=22151212 as well.
Several more tools listed in https://github.com/gaul/awesome-ld-preload/issues/3

Probably various repositories by https://github.com/yugr
- [ ] https://github.com/yugr/valgrind-preload  LD_PRELOAD-able library which runs all spawned processes under Valgrind. 

Maybe a few things under https://github.com/topics/preload-library

These can be nice for some quick hacks sometimes.

Ones I've actually used:
- [ ] ld-preload-open
- [ ] libleakmydata (it may be desirable to disable / patch out the webkit dependency in this by default?)
- [x] ip2unix (already packaged)
- [ ] https://github.com/ericpruitt/homeishome Override passwd->pw_dir for the current user's password database entry with $HOME. 

Edit, some more random links:
- https://github.com/AGWA/ldpreload
- https://github.com/msantos/libproxyproto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264535
