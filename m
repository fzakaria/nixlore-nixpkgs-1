From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: should restart on-failure by default
Date: Tue, 26 Dec 2023 21:43:20 +0000
Message-ID: <266837.c1869786188@nixpkgs.nixlore.dev>
In-Reply-To: <266837@nixpkgs.nixlore.dev>
References: <266837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266837#issuecomment-1869786188
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does frigate in fact crash for you regularly? I would really like to see some error logs in that case, so we can get to the root cause. In the meantime, I've prepared the `Restart=on-failure` change in the linked PR.
