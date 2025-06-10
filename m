From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.transmission: Service fails to launch
Date: Tue, 10 Jun 2025 09:40:39 +0000
Message-ID: <410761.c2958404047@nixpkgs.nixlore.dev>
In-Reply-To: <410761@nixpkgs.nixlore.dev>
References: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761#issuecomment-2958404047
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a very similar error with Prowlarr after a recent update of nixpkgs:

```
prowlarr.service: Failed to set up special execution directory in /var/lib: File exists
prowlarr.service: Failed at step STATE_DIRECTORY spawning /nix/store/zja357zfkbkvg870ws3vs3vl6qw5i8cp-prowlarr-1.36.3.5071/bin/Prowlarr: File exists
```
