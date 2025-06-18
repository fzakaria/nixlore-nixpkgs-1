From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 11:03:41 +0000
Message-ID: <409766.c2983739723@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2983739723
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my idea was to only get rid of the old build artifacts when the build has actually succeeded. Otherwise you'd get a black screen until the build finishes. But indeed if you append build logs the black screen would actually be useful.

Also, a "live build log" already happens right there in the terminal, not sure what the added benefit would be to also see it show up in the browser...
