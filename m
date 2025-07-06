From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 13:04:36 +0000
Message-ID: <422897.c3041454176@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3041454176
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I expect – well, I mean most servers or services have an option to pass a port on which the software is working, right? Nextcloud runs by default on port 80, and I expect to be able to change this in config to any other port (in this example 9000). It is like, a good widespread practice.

So I expect to set for example:

```
services.nextcloud.port = 9000;
```

And to see how Nextcloud is being started on port 9000.

It is possible to do with Snap package manager. So I also expect to be able to do this with nix package manager, too.
