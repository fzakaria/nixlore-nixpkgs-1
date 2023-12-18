From: "mdehollander" <mdehollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Mon, 18 Dec 2023 20:33:16 +0000
Message-ID: <274212.c1861569365@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1861569365
X-GitHub-Login: mdehollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just opened a PR to adjust the download link, see https://github.com/NixOS/nixpkgs/pull/275269 I checked on Friday if there was some ongoing work, but still overlooked this PR. Over the weekend the download link has been fixed by the todesktop.com devs.

The link structure can be `https://dl.todesktop.com/[[your_app_id]]/versions/[[version]]` see https://www.todesktop.com/docs/recipes/download-links-from-your-website#download-links, so for the 3.1.3 this is https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.3/linux/deb. This does not include the build string, so I think this should be stable with the next update. And then the ryantm bot can update it automatically.
