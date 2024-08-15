From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node-gyp: init at 10.2.0
Date: Thu, 15 Aug 2024 21:54:02 +0000
Message-ID: <334377.r2241416548@nixpkgs.nixlore.dev>
In-Reply-To: <334377@nixpkgs.nixlore.dev>
References: <334377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334377#pullrequestreview-2241416548
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for working on this. The `nodehun` package works, so I'm happy as far as the packages I maintain.

I wish this didn't require adding 5,000 lines of `package-lock.json` though. One of the main motivations mentioned in #229475 is to avoid having a centralized update script that takes 4 hours to run. But breaking that up into *separate* packages that have their own update scripts and a large increase in lockfile data doesn't necessarily seem like an improvement. I see the `node-gyp` repo doesn't provide a lockfile but it would be nice if there were some other way to do this. Approving though because I have no idea what that way would be :)

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
