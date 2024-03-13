From: "tobias-kuendig" <tobias-kuendig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lando: init at 3.20.8
Date: Wed, 13 Mar 2024 15:42:44 +0000
Message-ID: <295413.c1994713179@nixpkgs.nixlore.dev>
In-Reply-To: <295413@nixpkgs.nixlore.dev>
References: <295413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295413#issuecomment-1994713179
X-GitHub-Login: tobias-kuendig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state: I do get errors when running `lando start`, it works if I invoke the `bin/lando` script directly (outside of the Nix store).

```
Error response from daemon: Container ca7e4d2cd2153c62ef73ef0d84f42573c17bdb00265e19cfa74d667dbf3a53b6 is not running
```
