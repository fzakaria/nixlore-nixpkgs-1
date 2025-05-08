From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freewheeling: fix build
Date: Thu, 08 May 2025 09:42:52 +0000
Message-ID: <404620.c2862425116@nixpkgs.nixlore.dev>
In-Reply-To: <404620@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620#issuecomment-2862425116
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does build and run, but i can't seem to figure out how to make it output audio.

There is a [Quick Start Guide](https://github.com/free-wheeling/freewheeling/wiki/Quick-Start-Guide), and you can use something like `helvum` or `qpwgraph` instead of Jack to connect the inputs and outputs to microphone and speaker.
