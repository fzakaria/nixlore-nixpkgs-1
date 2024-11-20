From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jitsi-Meet option ` services.jitsi-meet.interfaceConfig` is deprecated in upstream.
Date: Wed, 20 Nov 2024 23:32:56 +0000
Message-ID: <357709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357709
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The Jitsi-Meet option `services.jitsi-meet.interfaceConfig` is now outdated as per upstream located here: https://github.com/jitsi/jitsi-meet/blob/master/interface_config.js

It would seem to be a bit better form to combine this into `services.jitsi-meet.config`?

Thank You!

## Notify maintainers

@cleeyv @ryantm @Lassulus @yayayayaka 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357709
