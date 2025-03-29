From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Sat, 29 Mar 2025 16:15:18 +0000
Message-ID: <391100.c2763623674@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#issuecomment-2763623674
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy 

```console
$ nix-build -A rabbitmq-java-client
    error: rabbitmq-java-client has been removed due to its dependency on Python2 and no interest in being maintained within the nixpkgs tree
```

Now that `rabbitmq-java-client` will be dropped, I've updated the order of the commits within the PR so that the `nixos/rabbitmq` module can continue to build regardless of which commit gets checked out.
