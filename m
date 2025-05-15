From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Thu, 15 May 2025 01:55:12 +0000
Message-ID: <402861.r2841947150@nixpkgs.nixlore.dev>
In-Reply-To: <402861@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#pullrequestreview-2841947150
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying to use only the client on Darwin, or are you hoping to run the daemon components as well?

Would it make sense to create multiple outputs?
