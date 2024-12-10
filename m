From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: 1.14.4 -> 1.14.5
Date: Tue, 10 Dec 2024 08:51:11 +0000
Message-ID: <363461.r2491481001@nixpkgs.nixlore.dev>
In-Reply-To: <363461@nixpkgs.nixlore.dev>
References: <363461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363461#pullrequestreview-2491481001
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on aarch64-darwin

```console
$ nix-build -A subversion
/nix/store/yfwgdflay0631ig4wyadcqqnm5m0a2y1-subversion-1.14.5
$ ./result/bin/svn --version
svn, version 1.14.5 (r1922182)
   compiled Nov 27 2024, 21:22:28 on aarch64-apple-darwin24.0.0

Copyright (C) 2024 The Apache Software Foundation.
This software consists of contributions made by many people;
see the NOTICE file for more information.
Subversion is open source software, see http://subversion.apache.org/

The following repository access (RA) modules are available:

* ra_svn : Module for accessing a repository using the svn network protocol.
  - handles 'svn' scheme
* ra_local : Module for accessing a repository on local disk.
  - handles 'file' scheme
* ra_serf : Module for accessing a repository via WebDAV protocol using serf.
  - using serf 1.3.10 (compiled with 1.3.10)
  - handles 'http' scheme
  - handles 'https' scheme

The following authentication credential caches are available:

* GPG-Agent
* Mac OS X Keychain
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
