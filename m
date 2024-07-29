From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Mon, 29 Jul 2024 15:29:43 +0000
Message-ID: <326513.c2256245606@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2256245606
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing. But it doesn’t matter; Hydra won’t build it and users can’t use it without overriding a big scary warning anyway. If someone manages to get a newer, non‐vulnerable version working, it can be added back. Though of course they’d have to re‐add `lockfile` and fix its tests situation. I’m not necessarily opposed to just fixing `lockfile` but it’s unclear whether `apache-airflow` is going to be updated any time soon anyway. cc @risicle
