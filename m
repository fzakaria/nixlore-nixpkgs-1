From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, qt6: use versioned QML import paths in wrappers
Date: Wed, 17 Jan 2024 08:39:30 +0000
Message-ID: <281486.c1895336130@nixpkgs.nixlore.dev>
In-Reply-To: <281486@nixpkgs.nixlore.dev>
References: <281486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281486#issuecomment-1895336130
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern I have with this is that it's no longer going to work with applications that vendor their own Qt, but I really hope none of those are importing nixpkgs QML, and if they are, there's going to be problems anyway.
