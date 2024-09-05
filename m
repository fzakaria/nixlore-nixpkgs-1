From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Thu, 05 Sep 2024 10:57:32 +0000
Message-ID: <320127.c2331224021@nixpkgs.nixlore.dev>
In-Reply-To: <320127@nixpkgs.nixlore.dev>
References: <320127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320127#issuecomment-2331224021
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is an interest but unfortunately I'm extremely busy myself these days.

Because of coupling of all node packages via node2nix in here it would be best to first do the upgrade of existing packages and resolve all issues which will raise with it. Then we can add new package easily without causing regressions.
