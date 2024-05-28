From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 28 May 2024 18:27:27 +0000
Message-ID: <315409.c2135870579@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2135870579
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sorry, haven't had the time to update my PR, so it's good if someone else picks it back up. Thanks a lot!

Some notes:

this PR depends on #277145 as it uses `lib.maintainers.jcelerier`, so this doesn't build currently.

For the commit conventions, an package update should look like `$package: $oldversion -> $newversion`, but since it both adds the package and updates it in the same PR, I think it's best to squash both commits, with description: `ossia-score: init at 3.2.0`.
