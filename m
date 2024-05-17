From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 17:27:45 +0000
Message-ID: <312465.c2118073391@nixpkgs.nixlore.dev>
In-Reply-To: <312465@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#issuecomment-2118073391
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I wonder if the mkYarnPackage should be fixed?

Hmm I think it uses IFD by default for convenience. So that people using it out of nixpkgs tree don't have to bump the deps hash all the time. By using `offlineCache = fetchYarnDeps`, you avoid IFD at the cost of it being a FOD (thus needing a hash).

> Your feedback was very appreciated

I'm glad I could help! :heart:
