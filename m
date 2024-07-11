From: "Lotbert" <Lotbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mattermost-desktop gitlab sso login fix.
Date: Thu, 11 Jul 2024 14:19:41 +0000
Message-ID: <279645.c2223066664@nixpkgs.nixlore.dev>
In-Reply-To: <279645@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645#issuecomment-2223066664
X-GitHub-Login: Lotbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag only one part of the fix was adressed in #301283. The line with starting with "Exec" is still buggy and preventing me from a login through SSO.

I also asked for fixing the remaining Issue [here](https://github.com/mattermost/mattermost/issues/28446)
