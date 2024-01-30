From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lomiri: OTA-4 update
Date: Tue, 30 Jan 2024 00:00:29 +0000
Message-ID: <284515.c1915791569@nixpkgs.nixlore.dev>
In-Reply-To: <284515@nixpkgs.nixlore.dev>
References: <284515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284515#issuecomment-1915791569
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's run some builds & tests (mostly of bigger / higher-up-the-tree packages). 

@OfBorg build ayatana-indicator-datetime.passthru.tests libayatana-common.passthru.tests lomiri.content-hub.passthru.tests lomiri.geonames.passthru.tests lomiri.history-service.passthru.tests lomiri.lomiri-indicator-network.passthru.tests lomiri.lomiri-terminal-app.passthru.tests lomiri.lomiri-ui-toolkit.passthru.tests lomiri.telephony-service.passthru.tests
