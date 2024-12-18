From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildpack: 0.36.0 -> 0.36.1
Date: Wed, 18 Dec 2024 06:20:44 +0000
Message-ID: <366053.c2550452918@nixpkgs.nixlore.dev>
In-Reply-To: <366053@nixpkgs.nixlore.dev>
References: <366053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366053#issuecomment-2550452918
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Right. I think that'll need to be disabled at some point as OfBorg gets deprecated further. Most of the important checks have already passed, and OfBorg wouldn't test anything new since this doesn't seem to have any separate tests.
