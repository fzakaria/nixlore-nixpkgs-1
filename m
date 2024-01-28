From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlalchemy: 2.0.21 -> 2.0.22
Date: Sun, 28 Jan 2024 21:00:05 +0000
Message-ID: <262551.c1913720413@nixpkgs.nixlore.dev>
In-Reply-To: <262551@nixpkgs.nixlore.dev>
References: <262551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262551#issuecomment-1913720413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last commit on sqlalchemy-utils was 7 months ago. The dependency runs via factory-boy, but is an extra just used for tests, so I'm killing that dependency chain, so we can move on.
