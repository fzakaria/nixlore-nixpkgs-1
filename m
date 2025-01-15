From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist 3.0.8 -> 3.1.9
Date: Wed, 15 Jan 2025 11:25:01 +0000
Message-ID: <373428.c2592443745@nixpkgs.nixlore.dev>
In-Reply-To: <373428@nixpkgs.nixlore.dev>
References: <373428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373428#issuecomment-2592443745
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `surrealdb` alone, it should be doable. So a test of its nixos module would be a great addition! We can issue queries [from the CLI](https://surrealdb.com/docs/surrealdb/cli/sql).

`surrealist` however is just a GUI client, so I don't see any possibility for an integration test there.
