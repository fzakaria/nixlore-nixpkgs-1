From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.10.2 -> 0.11.3
Date: Tue, 20 May 2025 23:26:26 +0000
Message-ID: <409206.c2896051834@nixpkgs.nixlore.dev>
In-Reply-To: <409206@nixpkgs.nixlore.dev>
References: <409206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409206#issuecomment-2896051834
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that is what we want

I don't think there's a clear right answer, so I'd say it's your call as maintainer.  

Does the app depend on any online services that may not be supported long-term?  That's the only other potential issue that comes to mind.

I guess an argument _against_ backporting is that the user can make the choice themselves by switching channels.
