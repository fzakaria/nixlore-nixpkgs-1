From: "OJII3" <OJII3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdeconnect-macos: init at master-5196-macos
Date: Mon, 14 Jul 2025 15:19:32 +0000
Message-ID: <425048.c3069992514@nixpkgs.nixlore.dev>
In-Reply-To: <425048@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048#issuecomment-3069992514
X-GitHub-Login: OJII3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE Connect depends on `extra-cmake-modules` to build from source, but that package doesn’t support` aarch64-darwin`. Given that, and the need to follow Nixpkgs conventions, building it seems quite difficult. 

Should I give up and close the PR, or continue by downloading the .dmg?
