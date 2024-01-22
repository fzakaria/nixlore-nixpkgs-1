From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 22 Jan 2024 12:28:00 +0000
Message-ID: <281183.c1903903182@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1903903182
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen you're missing a bump for the az-mgmt-compute dependency that's why the self-test of the cli are failing.

It needs to be bumped to 30.4.0 and there are also other dependencies that need a bump before the self-test passses.
