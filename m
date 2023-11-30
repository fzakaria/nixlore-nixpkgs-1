From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Thu, 30 Nov 2023 09:37:12 +0000
Message-ID: <271067.c1833406764@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1833406764
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case: This is missing test cases

This test: https://github.com/NixOS/nixpkgs/pull/270727/commits/28a3dc9036473793d7ea3a782a10e314cecfb186#diff-01800945c1d1316489cb95dcf6d13d9e33660ffc8a4f7b952ec20873cd46ef8a excerices this new functionality. It wouldn't work when we use the direct tmpfiles invocation because it needs sysusers to run BEFORE tmpfiles.

Also the acme tests excercises this. It was the test that showed that the previous change was a channel blocker.
