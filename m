From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] mdns-scanner: 0.16.1 -> 0.17.1
Date: Wed, 09 Jul 2025 07:46:38 +0000
Message-ID: <422658.c3051546936@nixpkgs.nixlore.dev>
In-Reply-To: <422658@nixpkgs.nixlore.dev>
References: <422658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422658#issuecomment-3051546936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:

```
error: rustc 1.86.0 is not supported by the following packages:
  mdns-scanner@0.17.1 requires rustc 1.88.0
  mds-cli@0.17.1 requires rustc 1.88.0
  mds-collector@0.1.0 requires rustc 1.88.0
  mds-config@0.17.1 requires rustc 1.88.0
  mds-default@0.17.1 requires rustc 1.88.0
  mds-dns-sd@0.1.0 requires rustc 1.88.0
  mds-ipinfo@0.1.0 requires rustc 1.88.0
  mds-log@0.1.0 requires rustc 1.88.0
  mds-netscan@0.1.0 requires rustc 1.88.0
  mds-tui@0.17.1 requires rustc 1.88.0
  mds-util@0.1.0 requires rustc 1.88.0
  mds-util@0.1.0 requires rustc 1.88.0
  mds-util@0.1.0 requires rustc 1.88.0
```
