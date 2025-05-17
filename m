From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web-unwrapped}: {fix,modernize} update script
Date: Sat, 17 May 2025 11:46:53 +0000
Message-ID: <407741.c2888334639@nixpkgs.nixlore.dev>
In-Reply-To: <407741@nixpkgs.nixlore.dev>
References: <407741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407741#issuecomment-2888334639
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It adds another dependency (gh)

It replaces `wget` with `gh`, which is arguably more correct in following its API than writing a curl request manually. Didn't know authentication was required for `gh`... Anyways, I added `/latest` so should be good now.
