From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Tue, 20 Jan 2026 13:20:58 +0000
Message-ID: <303209.c3772862721@nixpkgs.nixlore.dev>
In-Reply-To: <303209@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#issuecomment-3772862721
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 303209`
Commit: [`677c352a57b109d2d6e724b43a2a4e60890f761a`](https://github.com/NixOS/nixpkgs/commit/677c352a57b109d2d6e724b43a2a4e60890f761a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/677c352a57b109d2d6e724b43a2a4e60890f761a..pull/303209/head))
Merge: [`7b126269faaa91e469fa90e8acb0e51f479bb18e`](https://github.com/NixOS/nixpkgs/commit/7b126269faaa91e469fa90e8acb0e51f479bb18e)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/21172620114

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- terminusdb

---

Error logs: `aarch64-darwin`

terminusdb
<pre>% PL-Unit: copy_commits .... done
% PL-Unit: commit_application .... done
% PL-Unit: common_ancestor . done
% PL-Unit: commit_history .. done
% PL-Unit: inserts ...... done
% PL-Unit: instance_validation .. done
% PL-Unit: query_without_commit . done
% PL-Unit: branch_api ......... done
% PL-Unit: rebase ........ done
% PL-Unit: fast_forward_api ......... done
% PL-Unit: pack . done
% PL-Unit: fetch_api . done
% PL-Unit: remote_tests .... done
% PL-Unit: parse ... done
% PL-Unit: tus
ERROR: /nix/store/nk7znzk6alhyz7h3yj6afkzhg53zr42k-terminusdb-swi-prolog-9.2.9/lib/swipl/extra-pack/tus/prolog/tus.pl:958:
	error in setup: Socket error: Operation not permitted
make[1]: *** [distribution/Makefile.prolog:51: test] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5183-3339350024/source&#x27;
make: *** [Makefile:81: test] Error 2</pre>
