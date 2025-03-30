From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.6 -> 2.14.0
Date: Sun, 30 Mar 2025 09:39:34 +0000
Message-ID: <394517.c2764474587@nixpkgs.nixlore.dev>
In-Reply-To: <394517@nixpkgs.nixlore.dev>
References: <394517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394517#issuecomment-2764474587
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

soname bumped from `libxml2.so.2` to `libxml2.so.16`, it should be updated here:

https://github.com/NixOS/nixpkgs/blob/36d52c743d24ddd2c9b6f7162f9bd6f320621552/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix#L45

Did not review it further so far.
