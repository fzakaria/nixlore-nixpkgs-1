From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Flake) Build failure: edencommon (and therefore watchman) on arm64-darwin intermittently fails to build on master
Date: Sun, 29 Dec 2024 20:39:12 +0000
Message-ID: <368745.c2564833515@nixpkgs.nixlore.dev>
In-Reply-To: <368745@nixpkgs.nixlore.dev>
References: <368745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368745#issuecomment-2564833515
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already skip some tests in other Facebook packages so you can copy my code for that. (Sadly our default CMake/Ninja hooks don’t offer any convenient way to skip tests; I should fix that…)
