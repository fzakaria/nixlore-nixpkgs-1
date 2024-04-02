From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix for pyparsing 3.1.2
Date: Tue, 02 Apr 2024 13:05:45 +0000
Message-ID: <300887.c2031991732@nixpkgs.nixlore.dev>
In-Reply-To: <300887@nixpkgs.nixlore.dev>
References: <300887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300887#issuecomment-2031991732
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running puddletag in a plasma wayland environment shows this:

> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""

Adding qtwayland makes the message disappear.
