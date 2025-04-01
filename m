From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Modules.highctidh: init at 1.0.2025051200
Date: Tue, 01 Apr 2025 17:27:54 +0000
Message-ID: <395228.r2733523792@nixpkgs.nixlore.dev>
In-Reply-To: <395228@nixpkgs.nixlore.dev>
References: <395228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395228#pullrequestreview-2733523792
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This C library also provides Python bindings (ang Go bindings but I haven't gottern 'round to those yet). But upstream claims there's no way to reuse built C libraries when building the python module (explanation that I don't understand in code comment).

This is my best attempt at trying to

- keep it inside `pkgs/by-name`
- reuse facts between the two packages
- allow the `finalAttrs` pattern

If it's nonsense or outrageous, don't hold back--I've been through everything.
