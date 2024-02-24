From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Sat, 24 Feb 2024 07:58:16 +0000
Message-ID: <290280.c1962291224@nixpkgs.nixlore.dev>
In-Reply-To: <290280@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#issuecomment-1962291224
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e netcat has not encryption (and authentiication controls) so in an untrustworthy network the usage of vanilla netcat could be problematic. Unlike netcat, `sbd` offers some encryption on data flow. So, this is one use case. I understand the discussion on Matrix but I work in the InfoSec field so I understand the needs of a pentester, architect, blue teamer wherease people not working in this field cannot understand, mostly because InfoSec field is very huge. Feel free to tell your point, if you think it is a bad idea, I can close the PR.
