From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.3.2 -> 4.4.0
Date: Wed, 04 Sep 2024 20:45:23 +0000
Message-ID: <337764.c2329962855@nixpkgs.nixlore.dev>
In-Reply-To: <337764@nixpkgs.nixlore.dev>
References: <337764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337764#issuecomment-2329962855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ThePuzzlemaker for the links and the comment, and sorry it took me a while to get back to this. I added that upstream open patch to the PR, and I didn't experience the GLib-GIO-ERROR error you experienced - it is a common issue on systems without classic desktop environments. I also suspect it was an issue with musescore 4.3.2 (could you check?). If indeed that is the case, I won't try to solve that during the update.
