From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.10.2 -> 0.11.3
Date: Tue, 20 May 2025 22:32:42 +0000
Message-ID: <409206.c2895979587@nixpkgs.nixlore.dev>
In-Reply-To: <409206@nixpkgs.nixlore.dev>
References: <409206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409206#issuecomment-2895979587
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given NexusMods.App is still unstable and in development, I'm hesitant to backport updates.

To me this could be an argument in favour of backporting.  Is 0.10.2 really going to be usable long-term?  It doesn't look like they've ever pushed a patch update after a minor update, so I'd treat 0.10.2 as unsupported.

I don't really have a strong opinion either way, but we should either cut off 25.05 now, or plan on backporting everything < 2.0.
