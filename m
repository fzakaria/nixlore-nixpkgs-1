From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Thu, 19 Sep 2024 01:47:49 +0000
Message-ID: <342670.c2359805031@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2359805031
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the [example flake repo](https://github.com/BrainWart/Example/commit/1104eeca13445be623cc70b5a7037064a09ca9bb). Looks life if you're defining the targeted RIDs in the project file, they show up in the packages.lock.json file fine?
