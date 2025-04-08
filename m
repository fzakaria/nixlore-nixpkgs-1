From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 2.7.3 -> 2.10.5
Date: Tue, 08 Apr 2025 16:11:25 +0000
Message-ID: <396544.c2786971088@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544#issuecomment-2786971088
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the updated approach I tested building of all providers available via `nix-build  -I nixpkgs=. -E '(let pkgs = import <nixpkgs> {}; in  ( pkgs.apache-airflow.pythonPackages.apache-airflow.override { enabledProviders = [ "amazon" ]; } ))' `. Seems to work fine. Marking ready for review.
