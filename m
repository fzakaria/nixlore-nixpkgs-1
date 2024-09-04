From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akku commands print warnings from Guile
Date: Wed, 04 Sep 2024 23:01:28 +0000
Message-ID: <339501.c2330293159@nixpkgs.nixlore.dev>
In-Reply-To: <339501@nixpkgs.nixlore.dev>
References: <339501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339501#issuecomment-2330293159
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there was a PR: https://gitlab.com/akkuscm/akku/-/merge_requests/7, merged Feb 8, 2021. We're using v1.1.0, released on Feb 6. I bumped akku to `1.1.0-unstable-2024-03-03`, which removed the `guile-user` warnings, but not `guile: warning: failed to install locale`. Working on it
