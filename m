From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Fix marshalling of TOML datetimes
Date: Sun, 01 Dec 2024 20:26:33 +0000
Message-ID: <360860.c2510237991@nixpkgs.nixlore.dev>
In-Reply-To: <360860@nixpkgs.nixlore.dev>
References: <360860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360860#issuecomment-2510237991
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this allows `gitlab-runner` can be started and restarted after this change.
