From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Onionshare 2.6.2 won't connect to tor
Date: Sat, 16 Nov 2024 22:49:05 +0000
Message-ID: <356591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356591
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When onionshare tries to connect to a Tor daemon using the control socket, the progress gets stuck at 0% Connecting to the Tor network.

## Steps To Reproduce


To Reproduce

-    Set these settings:
-    Connect using socket file
-    Socket file = /var/run/tor/control
-    SOCKS port = 127.0.0.1, 9050
-   Try to connect (or test connection).

### Debug logs
Output of the GUI with --verbose

When onionshare initially tries to connect, the Tor daemon logs Aug 11 23:25:51.000 [notice] New control connection opened., indicating that it assumes a successful connection.

## Expected behavior

Onionshare connects to tor.

## Metadata

onionshare issue [1913](https://github.com/onionshare/onionshare/issues/1913) opened by @LordMZTE 

## Notify maintainers

@bbjubjub2494 

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356591
