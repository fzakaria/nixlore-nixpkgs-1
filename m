From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo{,-rs}: De-duplicate common code
Date: Tue, 28 Nov 2023 17:44:15 +0000
Message-ID: <263488.c1830374699@nixpkgs.nixlore.dev>
In-Reply-To: <263488@nixpkgs.nixlore.dev>
References: <263488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263488#issuecomment-1830374699
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased following the merge of #263471, now ready to merge.
This should be a lot easier to review, since Github does not display the entire diff from that PR in here.

> can you add "fixes #267054" somewhere in this pr?

Done!  (The only commit in the PR that was not from one of the 3 it depended on, was the last one)
