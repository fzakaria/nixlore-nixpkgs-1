From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: 27.0 -> 27.0.1
Date: Tue, 23 Jul 2024 15:37:26 +0000
Message-ID: <329427.c2245585829@nixpkgs.nixlore.dev>
In-Reply-To: <329427@nixpkgs.nixlore.dev>
References: <329427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329427#issuecomment-2245585829
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed check runs locally.

```
➤ ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
these 4 paths will be fetched (0.28 MiB download, 1.03 MiB unpacked):
  /nix/store/3sc0yv0bnhrlrnqasa5hbvdkn8zzc5dn-jq-1.6-dev
  /nix/store/8s18shh6aglz9w2zzrkwr7bgbc2g1nnv-jq-1.6-bin
  /nix/store/bfwvq5438hw2ycfnl8xyhljhn97klw4f-oniguruma-6.9.8-lib
  /nix/store/ngydafwn5kil236z3fp2anyxdq7wkf8p-jq-1.6-lib
copying path '/nix/store/bfwvq5438hw2ycfnl8xyhljhn97klw4f-oniguruma-6.9.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ngydafwn5kil236z3fp2anyxdq7wkf8p-jq-1.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8s18shh6aglz9w2zzrkwr7bgbc2g1nnv-jq-1.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3sc0yv0bnhrlrnqasa5hbvdkn8zzc5dn-jq-1.6-dev' from 'https://cache.nixos.org'...
Using HEAD commit 7598103cb1aa37863b9fa301ea9b06b63be6d6fb
Creating Git worktree for the HEAD commit in /run/user/1000/tmp.vzLzMjtPGG/merged.. Done
Fetching base branch master to compare against.. c755861181b982b522aed4eaabeeb4fdd9377a1b
Creating Git worktree for the base branch in /run/user/1000/tmp.vzLzMjtPGG/base.. Done
Merging base branch into the HEAD commit in /run/user/1000/tmp.vzLzMjtPGG/merged.. 2a299042de22d3aa2196238c72a94a0b0bc62a7a
Reading pinned nixpkgs-check-by-name version from pinned-version.txt.. 0.1.1
Building tool.. these 3 derivations will be built:

...truncated

/nix/store/nisq2b8js8fx86f0j2jrrk1iywd3m453-nixpkgs-check-by-name-0.1.1
Running nixpkgs-check-by-name..
Validated successfully
Cleaning up.. Done
```
