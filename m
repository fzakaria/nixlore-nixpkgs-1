From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, qt6: use versioned QML import paths in wrappers
Date: Wed, 17 Jan 2024 15:32:24 +0000
Message-ID: <281486.c1896056653@nixpkgs.nixlore.dev>
In-Reply-To: <281486@nixpkgs.nixlore.dev>
References: <281486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281486#issuecomment-1896056653
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could in theory do that, but that requires way more invasive changes on the Qt side of things, and there's still the question of how to handle unversioned paths should they exist.
