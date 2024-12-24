From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Tue, 24 Dec 2024 23:24:26 +0000
Message-ID: <367700.c2561487805@nixpkgs.nixlore.dev>
In-Reply-To: <367700@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#issuecomment-2561487805
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I curious about `ofborg`. Why it takes long time? @lucasew

A new commit restarts the process. And stuff is processed in a queue where there is other PRs.
