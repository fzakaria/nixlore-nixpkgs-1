From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Tue, 09 Sep 2025 17:42:29 +0000
Message-ID: <418955.c3271698724@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3271698724
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one thing I'm unsure about is how we'd qualify this

That's not feasible given the number of available apps. I would just rely on people reporting apps as broken. I know this is not the best practice, but I think in reality we can assume that 95%+ of apps will just work OOTB. There are not that many apps that do something that would not work on NixOS specifically.
Overall I think the change of approach reduces work, because currently apps need to be added manually, but then it will work the other way around and it will happen less often. I'm quite sure that there will be less broken apps than new apps being added.
