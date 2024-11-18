From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 18 Nov 2024 16:21:04 +0000
Message-ID: <354543.c2483514290@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2483514290
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make it possible, perhaps via a separate script, to update hashes / attributes given a specific JSON file - this way it'd be easier to debug and modify the behavior of the licenses and description translations.

After trying to update the packages to 3.3.0 I agree this idea. The current process took so long and couldn't be paused and checked.

On the other hand, updating individual fonts "seriously separately" is not so appealing, since `diff` outputs of the upstream `SHA-256.txt` show that there is almost nothing in common between, say, 3.2.1 and 3.3.0.
