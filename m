From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 20 Nov 2024 14:40:27 +0000
Message-ID: <352300.c2488763625@nixpkgs.nixlore.dev>
In-Reply-To: <352300@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#issuecomment-2488763625
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with my configuration. It is now properly able to detect whether we are running the correct kernel version.

Fails with this assert if boot.kernelPackages is set to any kernel older than 6.12.
```
SCX is only supported on kernel version >= 6.12.
```
