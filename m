From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sun, 28 Jan 2024 14:31:11 +0000
Message-ID: <284202.c1913616842@nixpkgs.nixlore.dev>
In-Reply-To: <284202@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#issuecomment-1913616842
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I'd prefer if there was an overridable option to disable the clipboard that was not required. As an awesome-wm user, I'd rather rarely need the wl-clipboard thing.

Though as an initial implementation I'd rather prefer something that pulls both and just works, rather than something that breaks and lets the user debug some random issue.
