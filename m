From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Wed, 22 Nov 2023 00:16:38 +0000
Message-ID: <268800.c1821894678@nixpkgs.nixlore.dev>
In-Reply-To: <268800@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#issuecomment-1821894678
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to create a container
```
$ distrobox create --name test --image debian
Creating 'test' using image debian       [ OK ]
Distrobox 'test' successfully created.
To enter, run:

distrobox enter test

$ distrobox enter test
 Error: could not start entrypoint.
{"msg":"exec container process (missing dynamic library?) `/usr/bin/entrypoint`: No such file or directory","level":"error","time":"2023-11-22T00:15:15.341593Z"}
```
