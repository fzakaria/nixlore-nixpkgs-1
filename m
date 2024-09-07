From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable test_circular_imports test
Date: Sat, 07 Sep 2024 16:14:20 +0000
Message-ID: <340324.c2335759614@nixpkgs.nixlore.dev>
In-Reply-To: <340324@nixpkgs.nixlore.dev>
References: <340324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340324#issuecomment-2335759614
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default sentry-sdk is on 1.45.0 right now and I don't expect further updates for it. We also have sentry-sdk_2, which home-assistant does not yet use.
