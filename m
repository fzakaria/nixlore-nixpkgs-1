From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-generate-config: observe device label if present
Date: Sun, 08 Sep 2024 10:17:40 +0000
Message-ID: <339995.c2336629064@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995#issuecomment-2336629064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not all that knowledgeable about this topic, but I guess I can review the process.

- Could you document the rationale for these priorities in a comment?

- This should - presumably - break a test case. Let's see:

@ofborg build nixos-install-tools.tests
