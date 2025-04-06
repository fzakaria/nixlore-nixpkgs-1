From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport release-24.11] pgadmin: 8.12 -> 9.2
Date: Sun, 06 Apr 2025 17:35:27 +0000
Message-ID: <396379.c2781525848@nixpkgs.nixlore.dev>
In-Reply-To: <396379@nixpkgs.nixlore.dev>
References: <396379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396379#issuecomment-2781525848
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed your reference to ` postgresqlTestHook: mark as broken for darwin`, sry. I would not backport this, because it causes some more packages to be marked broken, where they built fine "most of the time" before. This should only happen on master.
