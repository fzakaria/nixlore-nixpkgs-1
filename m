From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Sat, 30 Nov 2024 00:07:19 +0000
Message-ID: <349049.c2508744972@nixpkgs.nixlore.dev>
In-Reply-To: <349049@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#issuecomment-2508744972
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through a test run now, and it looks like there's a new problem with the switch to `switch-to-configuration-ng`. It also expects `/run/current-system` to exist when the action is `boot`.
