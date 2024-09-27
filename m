From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Fri, 27 Sep 2024 19:32:03 +0000
Message-ID: <343156.c2379928865@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2379928865
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec Still failed.

Well $badword. After combing the whole repo, and trying a few fixes, I think the only option is to disable those tests. If you want to disable them conditionally, you can use `disabledChecks = lib.optionals stdenv.hostPlatform.isDarwin [ TestSession_saveUserCache TestSession_GetUsers ];`
