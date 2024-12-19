From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Thu, 19 Dec 2024 19:34:48 +0000
Message-ID: <366247.r2515983563@nixpkgs.nixlore.dev>
In-Reply-To: <366247@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#pullrequestreview-2515983563
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did not know about the `getExe` and `getDev`, thanks :+1: . Good catch on the typo.
I wouldn't do the node-pre-gyp as dependency though to enable switching out the nodejs version more easily.
For the rest this seems a good improvement. 

Tested it and it all still works :slightly_smiling_face:
