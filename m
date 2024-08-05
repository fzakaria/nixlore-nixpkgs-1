From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: osquery-5.12.2
Date: Mon, 05 Aug 2024 19:36:30 +0000
Message-ID: <332533.c2269775393@nixpkgs.nixlore.dev>
In-Reply-To: <332533@nixpkgs.nixlore.dev>
References: <332533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332533#issuecomment-2269775393
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. I ran a bisect and this was broken by 80be92660e in #307068.
