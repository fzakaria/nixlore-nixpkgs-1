From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Fri, 06 Feb 2026 07:04:43 +0000
Message-ID: <419493.c3858427301@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3858427301
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR remove the need for the nix workaround suggested here [pop-os/cosmic-session#166 (comment)](https://github.com/pop-os/cosmic-session/issues/166#issue-3682328048)?

Yes, https://github.com/pop-os/cosmic-session/pull/180 will update PATH to the "correct" value.
