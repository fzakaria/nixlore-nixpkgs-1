From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Fri, 14 Feb 2025 20:53:50 +0000
Message-ID: <380503.c2660241695@nixpkgs.nixlore.dev>
In-Reply-To: <380503@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#issuecomment-2660241695
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `steel` I get this warning: `Unable to create repl history file "/nix/store/r7dvbi49n39hxnx5mnk2gcng7n68pr0r-steel-0.6.0-unstable-2025-02-13/lib/steel/history"` and when quitting the repl I get `Failed to save REPL history: Read-only file system (os error 30)`.

Should this be patched to use a path for example in the home directory?
