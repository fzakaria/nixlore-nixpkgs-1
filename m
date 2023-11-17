From: "allusive-dev" <allusive-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compfy: init at 1.7.0; picom-allusive: remove
Date: Fri, 17 Nov 2023 08:06:10 +0000
Message-ID: <268039.c1815906537@nixpkgs.nixlore.dev>
In-Reply-To: <268039@nixpkgs.nixlore.dev>
References: <268039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268039#issuecomment-1815906537
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davisrichard437 
Hopefully my changes have fixed it.
I tested and the package does build now,
About your question with using `picom.overrideAttrs` still. I am splitting the program off from being related with Picom and so that being why I made a custom derivation.
