From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opentalk: init at 25.1.3
Date: Wed, 03 Sep 2025 08:29:01 +0000
Message-ID: <419925.c3248215658@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925#issuecomment-3248215658
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, @niklaskorz, this looks good. I've been able to build the pieces for myself after bumping to the latest tags. Curious why you kept it as a draft.

The module isn't completely done yet (though that could be split into a separate PR), and also I'm still unsure about the update situation. All packages have to be updated in unison. The update script already correctly handles this by picking the respective packages versions from the release notes, but the nixpkgs update bot would still handle all of them in separate PRs, which isn't ideal. Technically that could be handled in a follow up, or we could remove the update scripts from `passthru` to make sure they must be updated manually. If you are aware of a better approach to handle updating a family of packages in `pkgs/by-name`, please let me know. :)
