From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 21 Jan 2024 15:09:05 +0000
Message-ID: <281819.c1902666013@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1902666013
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what's up with the CI check, but I saw a message about "by-name" being worked on, so perhaps it's only temporary?

Something is messed up there, here are the logs:
```
Checking whether the check succeeds on the base branch nixos-23.11
error: the following required arguments were not provided:
  --base <BASE>
```
Do you know if there is a way to have that one check re-run and see if it works now?
