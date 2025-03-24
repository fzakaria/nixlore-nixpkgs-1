From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrun: init at 0.1.15
Date: Mon, 24 Mar 2025 16:18:38 +0000
Message-ID: <392730.c2748693255@nixpkgs.nixlore.dev>
In-Reply-To: <392730@nixpkgs.nixlore.dev>
References: <392730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392730#issuecomment-2748693255
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a tool used to sandbox access to the filesystem (and network). The `installCheckPhase` shows how it can be used.

Here I created a directory and file, and then try out: no flag / `--ro` / `--rw`. Which should result in: error when reading, error when writing, no error, respectively.
