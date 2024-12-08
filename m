From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Sun, 08 Dec 2024 18:32:29 +0000
Message-ID: <357021.c2526312343@nixpkgs.nixlore.dev>
In-Reply-To: <357021@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#issuecomment-2526312343
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into it, and while it would be possible to package from source, the users would have to provide their own API keys for the build, which is unfortunate.

I'm guessing the prebuilt package contains the keys internally (using `import.meta.env` to embed them with vite)

I doubt the package authors want us to scrape those values, so I think packaging the prebuilt app is the way to go.
