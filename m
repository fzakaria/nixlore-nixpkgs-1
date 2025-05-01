From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Thu, 01 May 2025 18:39:41 +0000
Message-ID: <351093.c2845457290@nixpkgs.nixlore.dev>
In-Reply-To: <351093@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#issuecomment-2845457290
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using KDE, just a minimal Niri session. Has anyone successfully burned a CD without the suid or guid wrappers? I just searched around the web and every solution is to set suid or guid. @FliegendeWurst I believe the wrappers are actually needed.

- https://askubuntu.com/questions/1032903/problem-with-k3b-in-18-04-releases-cdrecord-has-no-permission-to-open-the-devi?noredirect=1&lq=1
- https://forum.siduction.org/index.php?topic=7331.0
 - https://forum.manjaro.org/t/k3b-permission-problems-burning-dvd/172150/6

There is this post from 2020 that has two alternative solutions for a similar problem but I don't know enough about kauth and dbus to try to see if they work.
https://www.linuxquestions.org/questions/slackware-14/dbus-error-with-k3b-setting-permission-missing-k3bhelper-4175670498/
