From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go_1_21/buildGo121Module: remove
Date: Thu, 26 Sep 2024 10:50:50 +0000
Message-ID: <344622.c2376605775@nixpkgs.nixlore.dev>
In-Reply-To: <344622@nixpkgs.nixlore.dev>
References: <344622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344622#issuecomment-2376605775
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  2 packages failed to build:

- bazel-watcher
- zincsearch

  6 packages built:

- datadog-agent
- datadog-process-agent
- nomad_1_6
- sensu-go-agent
- sensu-go-backend
- sensu-go-cli

@kalbasit for bazel-watcher
@dit7ya for zincsearch
