From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.69.1 -> 0.70.1
Date: Thu, 08 Aug 2024 06:17:06 +0000
Message-ID: <332310.c2275034694@nixpkgs.nixlore.dev>
In-Reply-To: <332310@nixpkgs.nixlore.dev>
References: <332310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332310#issuecomment-2275034694
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Portfolio seems to crash with the same reason as in https://github.com/NixOS/nixpkgs/issues/330889 . I initially thought it's related to updating. After reading further comments I saw that also older versions are already affected.
So I started to try to bisect what is causing the crash.
But haven't yet found time to fully went through.

Die to that I kept the PR closed as maybe someone else has time to take a look.

As the other issue was closed today, it might also be already solved (idk).
I can check later and reopen with 0.7.3 if it's working again.
