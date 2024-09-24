From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Tue, 24 Sep 2024 21:01:39 +0000
Message-ID: <343383.c2372379435@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2372379435
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev I just tested if playwright python cares if it's on the same version as the main package and it seems like it doesn't. I think this is only applicable for the main driver and browsers. So if we update the package ```playwright-driver``` independently from the python package we should be fine. I can change the update script in python-packages however it almost doesn't make sense for the python package to be updating the main playwright package. Would it be better if we had separate update scripts for each package?
