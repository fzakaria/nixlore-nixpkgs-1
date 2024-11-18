From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make node-based built-in LSPs work on NixOS
Date: Mon, 18 Nov 2024 16:38:36 +0000
Message-ID: <354063.c2483555590@nixpkgs.nixlore.dev>
In-Reply-To: <354063@nixpkgs.nixlore.dev>
References: <354063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354063#issuecomment-2483555590
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I the only one now having to build zed entirely on my own machine? (It doesn't use the cache for the FHS or normal version).
> 
> This was never the case before

This should be fixed once https://github.com/NixOS/nixpkgs/pull/356459 lands in unstable (and 24.11).
