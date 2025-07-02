From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 5.11.2 -> 5.12.1
Date: Wed, 02 Jul 2025 19:34:49 +0000
Message-ID: <421709.c3029095834@nixpkgs.nixlore.dev>
In-Reply-To: <421709@nixpkgs.nixlore.dev>
References: <421709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421709#issuecomment-3029095834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same build failure for darwin already happens on master. I suggest creating an issue about it or working together on a fix in a follow up PR. Since mattermost-desktop is currently using the EOL electron 34 and this PR fixes this, I'd like to go ahead with it.
