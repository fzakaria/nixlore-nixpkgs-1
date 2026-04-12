From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Sun, 12 Apr 2026 18:29:44 +0000
Message-ID: <380823.c4232367178@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-4232367178
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- v20.2.1 now includes the PyO3 patch upstream.
- With the merge of #494583 we now have a [Readme including a Python section for Ceph](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ce/ceph#python) specifically.
- The merge of that PR also has largely 'fixed' the PyO3 issues by merging the upstream workaround using a proxy object to run the commands in a separate process.
- Some other modules which are still affected are documented in the Readme (*diskprediction_local* and *cephadm*).
- We might want to keep an eye on https://github.com/ceph/ceph/pull/67904, part of which currently lives in *nixpkgs* as a vendored patch.

I think that's all that's changed in regards to PyO3.
