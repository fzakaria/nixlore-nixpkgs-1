From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.10.2 -> 0.11.3
Date: Tue, 20 May 2025 22:44:23 +0000
Message-ID: <409206.c2895994142@nixpkgs.nixlore.dev>
In-Reply-To: <409206@nixpkgs.nixlore.dev>
References: <409206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409206#issuecomment-2895994142
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is 0.10.2 really going to be usable long-term? It doesn't look like they've ever pushed a patch update after a minor update, so I'd treat 0.10.2 as unsupported.

Usable? Probably yes. Supported? Probably not.

The main reason we didn't backport to 24.11 was the same reason we have a release note in 25.05; breaking changes to app-state requiring the user to "uninstall" manually.

That side of the app looks to have stabilised to the point where it will usually import old app-state without issue; so we no longer need to avoid backports due to known upgrade issues.

If we want to maintain having a "supported" version on the stable channel, we should backport all updates. I believe only the latest version is ever considered "supported".

If that is what we want, I'll follow your earlier advice and make the release note wording less version-specific.
