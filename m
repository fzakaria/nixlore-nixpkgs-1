From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature requiement: `pkg-config` support of `hdf5` series packages needed
Date: Fri, 17 Nov 2023 15:50:58 +0000
Message-ID: <268125.c1816670732@nixpkgs.nixlore.dev>
In-Reply-To: <268125@nixpkgs.nixlore.dev>
References: <268125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268125#issuecomment-1816670732
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pkg-config files are in the dev output:
```
$ nix-shell -p hdf5 pkg-config hdf5.dev
$ pkg-config --cflags hdf5
-I/nix/store/2fvcrdqbqwzwaj1lcn30iv0nq32qvxsl-hdf5-1.14.2-dev/include
```
