From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, qt6: use versioned QML import paths in wrappers
Date: Wed, 17 Jan 2024 15:35:15 +0000
Message-ID: <281486.c1896062605@nixpkgs.nixlore.dev>
In-Reply-To: <281486@nixpkgs.nixlore.dev>
References: <281486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281486#issuecomment-1896062605
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could in theory do that, but that requires way more invasive changes on the Qt side of things

 I would argue some filtering/sorting after all the search paths have been collected is not that invasive.

> and there's still the question of how to handle unversioned paths should they exist.

That's why we might just sort the paths, so the unversioned ones are still available for use, albeit with a lower priority.
