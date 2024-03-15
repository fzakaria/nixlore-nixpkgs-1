From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: support v29 binary option
Date: Fri, 15 Mar 2024 18:52:10 +0000
Message-ID: <296218.c2000261175@nixpkgs.nixlore.dev>
In-Reply-To: <296218@nixpkgs.nixlore.dev>
References: <296218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296218#issuecomment-2000261175
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296218` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- podman-desktop

  12 packages built:

- bruno
- camunda-modeler
- drawio
- electron
- freetube
- nix-tour
- pritunl-client
- r2modman
- uivonim
- vieb
- youtube-music
- ytdownloader

The failing package (`podman-desktop`) already failed to build just prior to the introduction of Electron v29, so that failure is unrelated to the update.
