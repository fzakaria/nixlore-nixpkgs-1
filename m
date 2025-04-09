From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 14:46:13 +0000
Message-ID: <397129.c2789991637@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2789991637
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One important difference between this PR and yours is that this one is _additive_ though. jdk23 isn't replaced here as of now. I saw some discussion in your thread. Is there a consensus on that?

I'm not sure about consensus per se, but doing only the step of adding 24 now seems noncontroversial, and how fast we drop jdk23 can be discussed further after that.
