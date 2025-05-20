From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Tue, 20 May 2025 09:59:07 +0000
Message-ID: <392710.c2893729203@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2893729203
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mertalev Thanks a lot for the heads up! Rustc in nixpkgs has been updated to 1.87.0 in https://github.com/NixOS/nixpkgs/pull/407444, so we should be able to update this PR to 0.3.0 in the coming weeks, once the rustc update hits master.

> We'll remove pgvecto.rs support later in the coming months

Do you have any estimate for how long you're going to support pgvecto.rs? Afaik rustc won't be updated in NixOS 25.05, so we won't be able to get vectorchord (without extensive patching like I mentioned in previous comments) in the NixOS stable channel until the end of November (for NixOS 25.11).
