From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build with dockerTools fails in GitHubRunnern
Date: Fri, 13 Jun 2025 14:47:13 +0000
Message-ID: <416467.c2970638124@nixpkgs.nixlore.dev>
In-Reply-To: <416467@nixpkgs.nixlore.dev>
References: <416467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416467#issuecomment-2970638124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> docker-layer-iglu-builder> switch_root: can't execute

It tries to execute a binary for the wrong architecture. Maybe we need to use nativeBuildInputs or buildPackages somewhere in the code relevant for runAsRoot?
