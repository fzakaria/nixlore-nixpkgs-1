From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Thu, 22 Jan 2026 18:39:11 +0000
Message-ID: <416165.c3786069489@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3786069489
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mjm could you check if https://github.com/strangeglyph/nixpkgs/tree/patch-sabnzbd-intermediate-config works for you?

yeah it's working over here. it might be good to clean up the tmpfile afterwards. right now it's being left in /tmp.
