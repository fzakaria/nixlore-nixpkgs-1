From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 4.9.1 -> 4.19.2, gradio-client: 0.7.3 -> 0.10.1
Date: Thu, 29 Feb 2024 20:41:46 +0000
Message-ID: <292195.c1971924168@nixpkgs.nixlore.dev>
In-Reply-To: <292195@nixpkgs.nixlore.dev>
References: <292195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292195#issuecomment-1971924168
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to build fine, why is this draft?

I haven't tested it yet.

> Please split into two commits

The problem is that one change without the other produces a broken build.
