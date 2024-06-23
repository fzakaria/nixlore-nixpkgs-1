From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mattermost.plugins doesn't install the plugins?
Date: Sun, 23 Jun 2024 07:10:51 +0000
Message-ID: <321536.c2184753750@nixpkgs.nixlore.dev>
In-Reply-To: <321536@nixpkgs.nixlore.dev>
References: <321536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321536#issuecomment-2184753750
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I think I'm doing something similar to that test when adding plugins. But somehow I'm missing the "unpack plugins" step to populate the $pluginDir/server directory.. Will look more carefully again; ---
But are you suggesting that this PR is necessary to get the plugins working again? Or plugins should be working with 24.05 already?
