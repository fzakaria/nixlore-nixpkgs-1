From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Wed, 10 Jan 2024 21:20:54 +0000
Message-ID: <273807.c1885752845@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1885752845
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
heimdal> FAIL: check-ldap
heimdal> ================
heimdal> Unrecognized database type (mdb)
heimdal> slapadd: bad configuration file!
heimdal> Unrecognized database type (mdb)
heimdal> slapadd: bad configuration file!
heimdal> Unrecognized database type (mdb)
heimdal> slapadd: bad configuration file!
heimdal> FAIL check-ldap (exit status: 1)
```
