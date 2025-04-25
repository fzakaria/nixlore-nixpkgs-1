From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Fri, 25 Apr 2025 11:16:47 +0000
Message-ID: <397639.c2830131844@nixpkgs.nixlore.dev>
In-Reply-To: <397639@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#issuecomment-2830131844
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, you added the dependency that would have been installed with `npx`.

I think the better solution would be to just patch that script out.
Or, since it doesn't seem like any of them are required, just disabling all scripts would work fine too.
