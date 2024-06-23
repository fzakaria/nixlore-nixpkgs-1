From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: Frameworks 6.2.x -> 6.3
Date: Sun, 23 Jun 2024 18:30:48 +0000
Message-ID: <318031.c2185263420@nixpkgs.nixlore.dev>
In-Reply-To: <318031@nixpkgs.nixlore.dev>
References: <318031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318031#issuecomment-2185263420
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I found it: once https://download.kde.org/stable/frameworks/ lists a new version, update the base URL in "pkgs/development/libraries/kde-frameworks/fetch.sh". guess we'll have to wait, and not update kdiff3 for now. :) thanks.
