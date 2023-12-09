From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 09 Dec 2023 23:46:22 +0000
Message-ID: <270372.c1848783454@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-1848783454
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [project FAQ](https://github.com/Nexus-Mods/NexusMods.App/tree/17bf70e8136b4f8daebaef291817e397cd0b9476#faq):

> Do not ask for support for these tools until official announcements and a product launch is made.

So we should probably leave this as a draft PR until launch.

Feel free to add more tests or other improvements. AFAIK, we don't want tests which rely on third party services anywhere in nixpkgs, so we probably can't test login, unless there's a Nexus Mods server we can run as part of the test.

Update: This notice is gone, and [@halgari has said "the app currently runs on Windows and Linux"](https://www.nexusmods.com/news/14930), so we can move on to adapt their build scripts to produce runnable commands.
