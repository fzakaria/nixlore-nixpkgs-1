From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Wed, 30 Apr 2025 04:24:31 +0000
Message-ID: <394797.c2840768075@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2840768075
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt That is a good point, and strange that didn't happen. I'd have thought codeowner pings would have handled it, but alas. ci is listed in the owners file, so I was under the assumption that the right people had been pinged. ☹️

That aside, I am up for doing whatever we think is best as a project. This change was meant to reduce boilerplate and ultimately ping @NixOS/* down the line. If we didn't pull in the right people, well, we should just make sure everyone is aware next time.
