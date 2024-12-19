From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk-server: Can not set ENV variables
Date: Thu, 19 Dec 2024 14:04:42 +0000
Message-ID: <366549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366549
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Using the [`rustdesk-server` ](https://search.nixos.org/packages?channel=unstable&show=rustdesk-server&from=0&size=50&sort=relevance&type=packages&query=rustdesk-server) package it is possible to set additional command line arguments for the signal and relay server:
E.g. with with the `relay.extraArgs` or the deprected `extraRelayArgs`.

However some options, such as `RUST_LOG`, which I want to use to debug a problem with my installation, can only be set by ENV variables and not by command line arguments.

The Rustdesk documentation shows those ENV variables: https://github.com/rustdesk/rustdesk-server?tab=readme-ov-file#env-variables

Please expose a way to set the ENV variables that the Rustdesk signal and relay server are started with! 

## Expected behavior

I can set env variables such as `RUST_LOG` for both servers,
`DB_URL` for hbbs, `DOWNGRADE_START_CHECK` for hbbr, etc. - as well as any other future ENV variables that Rustdesk may expose in the future. Preferably a list of key-value pairs where I can set my own ENV variables.

## Notify maintainers

@tjni @gaelreyrol Much appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366549
