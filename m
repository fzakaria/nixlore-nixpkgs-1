From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Sun, 16 Mar 2025 23:59:46 +0000
Message-ID: <390235.c2727728432@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#issuecomment-2727728432
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there ^^
In order for this PR to be considered for review, you will need to fixup your commits, as this PR should only contain one commit per task completed. Here these are the `ytermusic` and the `maintainer-list` changes.

The commits labelled `updating ytermusic` and `updating` should be combined into a singular commit with the message `ytermusic: remove Cargo.lock`.

The other commit (`adding maintainer details`) should be reworded into `maintainer-list: add Lite5h4dow`. 
This assumes you intend to actually maintain packages in nixpkgs. If this is not the case, then you can remove that commit from this PR, and it will still be eligible for acceptance.
