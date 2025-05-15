From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Thu, 15 May 2025 06:32:14 +0000
Message-ID: <402167.c2882715009@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2882715009
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm slightly confused on how [Ofborg succeeded on darwin](https://github.com/NixOS/nixpkgs/pull/402167/checks?check_run_id=41860995810), but thanks for reporting this!

It was only marked as broken last week (in 59a57736847d941843bc210ca48885b2f771462f), which was either after the OfBorg run or after your last push. (I forget if OfBorg merges into master or not, and I can’t check exact dates right now because GitHub’s mobile site sucks.)
