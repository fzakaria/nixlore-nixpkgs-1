From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable tests
Date: Thu, 18 Dec 2025 13:17:20 +0000
Message-ID: <404902.c3670258321@nixpkgs.nixlore.dev>
In-Reply-To: <404902@nixpkgs.nixlore.dev>
References: <404902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404902#issuecomment-3670258321
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Lets move the discussion to the 259 WIP PR. Perhaps it ran unit tests but not integration tests? Seems the systemd folks changed something in the meson that broke that use-case
