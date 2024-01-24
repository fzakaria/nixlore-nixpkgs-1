From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Wed, 24 Jan 2024 12:51:57 +0000
Message-ID: <281858.c1908064507@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1908064507
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now newly ofborg complains

```
       error: attribute 'fetchPypi' missing

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/tools/filesystems/ceph/default.nix:183:15:

          182|       cryptography-vectors = (self.callPackage ../../../development/python-modules/cryptography/vectors.nix { }).overridePythonAttrs (old: {
          183|         src = self.fetchPypi {
             |               ^
          184|           pname = "cryptography_vectors";
```

Not sure what that is yet.
