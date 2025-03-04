From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 04 Mar 2025 18:03:28 +0000
Message-ID: <367229.c2698487817@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2698487817
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the comment, python is used for generating completion files. That seems an important feature to support out of the box. (I haven't validated the comment's correctness) Most users will expect this from fish, myself included.

I would suspect for most users, they already have python installed, so the real world impact isn't an extra 120MB. We could add a minimal version I suppose, but if you already have a python from the same nixpkgs instance it'll be a false savings.
