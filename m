From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 12 Feb 2025 15:59:18 +0000
Message-ID: <360151.c2654150237@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2654150237
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a mirror unstable?
> 
> Edit: Before you commit, make sure to run generate.sh one more time. (It worked with API 35 after that)

Yes I noticed this too! The Google's upstream packages are not stable and sometime they are changing, so we have to run `generate.sh` again!
