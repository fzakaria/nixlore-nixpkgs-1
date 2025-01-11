From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Sat, 11 Jan 2025 23:15:48 +0000
Message-ID: <367107.c2585475532@nixpkgs.nixlore.dev>
In-Reply-To: <367107@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#issuecomment-2585475532
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reasons for not squashing the last three (init, fixup 1, fixup 2) into just the init commit? No need for the co-author, if you don't want to have it on your "init 0.5.0" commit.

There was no particular reason. I've squashed the other two too now.

Regardless, I noticed that 0.6.0 was released upstream (for netbox 4.2.0 support). Should I update this PR for the new release of the plugin or open a second PR after this is merged?
