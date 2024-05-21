From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/stalwart-mail: Add test for server version >= 0.7
Date: Tue, 21 May 2024 10:31:11 +0000
Message-ID: <313096.c2122307849@nixpkgs.nixlore.dev>
In-Reply-To: <313096@nixpkgs.nixlore.dev>
References: <313096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313096#issuecomment-2122307849
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stalwart-mail 0.8 throws following errors while the test itself succeeds

```
machine # [    6.527263] stalwart-mail[800]: ERROR: Build error for key "*": Failed to update configuration: Internal Error: Failed to write local configuration file: Read-only file system (os error 30)
machine # [    6.533033] stalwart-mail[800]: ERROR: Build error for key "certificate.snakeoil": No certificates found.
```

maybe we can ignore the first error because we'll leave the configuration file read-only
