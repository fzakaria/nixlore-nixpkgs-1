From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Tue, 12 Mar 2024 16:16:12 +0000
Message-ID: <274481.c1992038982@nixpkgs.nixlore.dev>
In-Reply-To: <274481@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-1992038982
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aciceri I think it would be good to package the tools separately. You can find the individual Cargo.toml files for the respective CLI tools in the folders, for example "client" for `attic` and "server" for `atticd`. Maybe you can also have a look at the [package.nix inside the attic repo](https://github.com/zhaofengli/attic/blob/main/package.nix

If you want, I can have a look at splitting up the packages, as well. But that'll probably take at least until the weekend.
