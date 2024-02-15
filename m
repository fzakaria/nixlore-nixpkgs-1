From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 15 Feb 2024 11:53:55 +0000
Message-ID: <287236.c1945948243@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1945948243
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround to lack of some configurations outside `netbird up` I have resorted to adding `/etc/netbird-<name>/config.d/*.json` handling in `preStart` and fixed the segfault during incomplete config startup  with https://github.com/netbirdio/netbird/pull/1586
