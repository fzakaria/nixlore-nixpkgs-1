From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Mon, 16 Mar 2026 10:01:17 +0000
Message-ID: <405548.c4066494214@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-4066494214
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will look into updating this PR to the latest version when I have time.
Apparently I've also been told that nothing should be added in `pkgs/top-level/`if there's no `override`. This would also solve the current merge conflict.

**Edit - June 19**: The full, newer version of amulet-map-editor is not free anymore (paid licenses). So I plan to split this package using a `legacy ?` flag into 2 separate versions of amulet-map-editor. Legacy version would be the last/most stable commit/version before the project started using paid licenses, and an up-to-date version which you'll have to activate with a paid license key. Any thoughts on this?
