From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] Update moto and dependency py-partiql-parser to latest versions
Date: Tue, 28 Nov 2023 00:20:35 +0000
Message-ID: <270516.c1828855592@nixpkgs.nixlore.dev>
In-Reply-To: <270516@nixpkgs.nixlore.dev>
References: <270516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270516#issuecomment-1828855592
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review build phase ran for 30 minutes, results:

8 packages marked as broken and skipped:
home-assistant-component-tests.datadog home-assistant-component-tests.telegram_bot piper-train piper-train
.dist python310Packages.elegy python310Packages.elegy.dist python311Packages.elegy python311Packages.elegy
.dist

8 packages failed to build:
home-assistant-component-tests.caldav home-assistant-component-tests.intellifire home-assistant-component-
tests.telegram home-assistant-component-tests.websocket_api python310Packages.aioboto3 python310Packages.a
ioboto3.dist python311Packages.aioboto3 python311Packages.aioboto3.dist

notably the hass caldav and websocket test failures don't seem to be present in the main pr.
