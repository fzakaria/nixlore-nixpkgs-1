From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Sun, 23 Mar 2025 20:52:53 +0000
Message-ID: <309123.r2708791142@nixpkgs.nixlore.dev>
In-Reply-To: <309123@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#pullrequestreview-2708791142
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Whether it's patched into the source or added as a runtime dep, `ollama` should be added alongside `curl`. See:

https://github.com/David-Kunz/gen.nvim/blob/c9a73d8c0d462333da6d2191806ff98f2884d706/lua/gen/init.lua#L52
