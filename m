From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_20: 20.19.2 -> 20.19.3
Date: Mon, 30 Jun 2025 12:51:26 +0000
Message-ID: <421161.c3019035868@nixpkgs.nixlore.dev>
In-Reply-To: <421161@nixpkgs.nixlore.dev>
References: <421161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421161#issuecomment-3019035868
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421161`
Commit: `b251558c637a8c3f87fe511feb9932030049756d`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- electron-fiddle

  :x: 1 package failed to build:

- github-runner

  :white_check_mark: 59 packages built:

- balena-cli
- base16-builder
- bitwarden-cli
- bitwarden-desktop
- claude-code
- clever-tools
- code-server
- corepack_20
- dashy-ui
- devcontainer
- ethercalc
- gitlab
- gitlab-ee
- httptoolkit
- httptoolkit-server
- isso
- isso.dist
- isso.doc
- jellyfin
- jellyfin-media-player
- jellyfin-web
- lemmy-ui
- math-preview
- matrix-appservice-discord
- mealie
- mealie.dist
- meshcentral
- netlify-cli
- nodejs-slim_20
- nodejs-slim_20.dev
- nodejs-slim_20.libv8
- nodejs_20
- nodejs_20.dev
- nodejs_20.libv8
- onlykey
- outline
- paperless-ngx
- paperless-ngx.dist
- peertube
- peertube.cli
- peertube.runner
- postgresql13Packages.plv8
- postgresql14Packages.plv8
- postgresql15Packages.plv8
- postgresql16Packages.plv8
- postgresqlPackages.plv8 (postgresql17Packages.plv8)
- redisinsight
- rqbit
- scanservjs
- send
- sieve-editor-gui
- slskd
- snyk
- taler-challenger
- taler-merchant
- taler-sync
- taler-wallet-core
- tandoor-recipes
- whitebophir

---

Error logs: `x86_64-linux`

github-runner
<pre>  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatchesJobRequest(billingOwnerId: "billingOwnerId") [19 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequestStopOnExpiredRequest [79 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.RenewJobRequestSameAgentNameIgnored [117 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequestFirstRenewRetrySixTimes [91 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatchesOneTimeJobRequest [31 ms]
[xUnit.net 00:00:20.97]   Finished:    Test
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.RenewJobRequestNewAgentNameUpdatesSettings [108 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequestStopOnJobTokenExpiredExceptions [59 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequestRecoverFromExceptions [112 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.RenewJobRequestNullAgentNameIgnored [107 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequestStopOnJobNotFoundExceptions [57 ms]
  Passed GitHub.Runner.Common.Tests.Listener.JobDispatcherL0.DispatcherRenewJobRequest [68 ms]
  Passed GitHub.Runner.Common.Tests.ExtensionManagerL0.LoadsTypeFromString [26 ms]
  Passed GitHub.Runner.Common.Tests.ExtensionManagerL0.LoadsTypes [29 ms]

Test Run Failed.
Total tests: 669
     Passed: 668
     Failed: 1
 Total time: 30.3812 Seconds</pre>
