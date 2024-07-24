From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-shell: init package and module
Date: Wed, 24 Jul 2024 16:42:52 +0000
Message-ID: <329677.c2248468780@nixpkgs.nixlore.dev>
In-Reply-To: <329677@nixpkgs.nixlore.dev>
References: <329677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329677#issuecomment-2248468780
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to use the releases and added an update script. The update bot (r-ryantm) would pick up updates as long as the deps/build process hasn't changed; if it has I'd have to bump versions manually.
