From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zed-editor: 0.176.2 -> 0.176.3
Date: Fri, 07 Mar 2025 13:43:39 +0000
Message-ID: <387808.c2706488781@nixpkgs.nixlore.dev>
In-Reply-To: <387808@nixpkgs.nixlore.dev>
References: <387808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387808#issuecomment-2706488781
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I was wondering why the updateScript didn't automatically commit the cargoHash change, just noticed that it's using `gitUpdater`. Let's change that to `nix-update-script` next time.
