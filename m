From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fishtape_4: init at 4.1.1
Date: Fri, 11 Dec 2026 15:36:43 +0000
Message-ID: <597024.r6301559961@nixpkgs.nixlore.dev>
In-Reply-To: <597024@nixpkgs.nixlore.dev>
References: <597024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597024#pullrequestreview-6301559961
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The comment just above the change in `‎pkgs/shells/fish/plugins/default.nix` should be reworded to say that major versions of fishtape aren't compatible (to include 4.x, since it only refers to 2.x and 3.x currently).
- You can also drop the command used to obtain the hash in the commit message. The diff and changelogs links are enough there.

Other than that, this looks good to me!
