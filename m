From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: 27.0.1 -> 27.0
Date: Tue, 16 Jul 2024 12:19:21 +0000
Message-ID: <327631.c2230748633@nixpkgs.nixlore.dev>
In-Reply-To: <327631@nixpkgs.nixlore.dev>
References: <327631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327631#issuecomment-2230748633
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only 27 is broken, I think we probably only want to revert version 27 and not both. It would also be helpful to document why reverting in the commit description.
