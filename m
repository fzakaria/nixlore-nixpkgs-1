From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: pass --checkout when fetching submodules
Date: Thu, 17 Jul 2025 14:55:46 +0000
Message-ID: <286228.c3084392675@nixpkgs.nixlore.dev>
In-Reply-To: <286228@nixpkgs.nixlore.dev>
References: <286228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286228#issuecomment-3084392675
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron `tests.fetchurl.header` did not fail when ran on my machine, `tests.fetchgit.dumb-http-signed-tag` failed due to `git.scottworley.com` being down, and the others don't seem related to git. Does that all seem accurate?
