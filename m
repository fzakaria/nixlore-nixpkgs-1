From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-push-qml: init at 0-unstable-2022-09-15
Date: Sat, 03 Feb 2024 11:29:23 +0000
Message-ID: <285876.c1925290791@nixpkgs.nixlore.dev>
In-Reply-To: <285876@nixpkgs.nixlore.dev>
References: <285876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285876#issuecomment-1925290791
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LAL test issue reported upstream: https://gitlab.com/ubports/development/core/lomiri-app-launch/-/issues/19

Will disable the test (and apply another patch) separately, let's just retry for now.

@OfBorg build lomiri.lomiri-push-qml lomiri.lomiri-push-qml.passthru.tests
