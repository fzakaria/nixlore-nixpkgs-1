From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.8.1 -> 16.9.2; nixos/gitlab: switch to sidekiq-cluster
Date: Thu, 07 Mar 2024 13:59:29 +0000
Message-ID: <287101.c1983565310@nixpkgs.nixlore.dev>
In-Reply-To: <287101@nixpkgs.nixlore.dev>
References: <287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287101#issuecomment-1983565310
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for leaving this open for so long. I was sick and cou ldn't find the energy to resolve the issue with the broken vendored sidekiq dependency.

In the meantime, maintainers in the NixOS/GitLab Matrix channel have suggested to switch to sidekiq-cluster. This sidesteps the underlying issue with sidekiq, but at least allows us to continue on.

The cherry-picked commits seem to work, as the NixOS test for 16.9.1 passes again. Currently building the test for 16.9.2. Thanks @ajs124 for your patch <3
