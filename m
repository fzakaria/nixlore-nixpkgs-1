From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd 257
Date: Fri, 20 Dec 2024 07:10:13 +0000
Message-ID: <356818.r2516909018@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818#pullrequestreview-2516909018
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks good to me, @philiptaron has done extensive testing (thanks!), and I looked through the systemd NEWS changelog and saw nothing else that needs changing. The eval error in CI appears to be unrelated. Let's send it, and figure out any unexpected fallout in staging.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
