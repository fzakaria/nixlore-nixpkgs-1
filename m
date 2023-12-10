From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnome-resources: init at 1.2.1
Date: Sun, 10 Dec 2023 15:23:20 +0000
Message-ID: <272993.c1848995204@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993#issuecomment-1848995204
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed the commit mess. I think the right fix here is to pick that patch but drop the name `gnome-resources` (with an alias, since I did introduce it for a short while), as the upstream name seems to only be `resources` even if it's primarily a gnome app.
