From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] audiobookshelf: 2.7.1 -> 2.7.2, add updatescript, move to by-name
Date: Thu, 18 Jan 2024 20:15:55 +0000
Message-ID: <281851.c1899142486@nixpkgs.nixlore.dev>
In-Reply-To: <281851@nixpkgs.nixlore.dev>
References: <281851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281851#issuecomment-1899142486
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be a big migration, but I know of no reason we can't move ahead of time. In this case I only moved to by-name because the path is coded in the update script. So either fix now when introducing, or fix later after the big migration.
