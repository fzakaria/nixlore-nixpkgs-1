From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Fri, 01 Mar 2024 15:56:41 +0000
Message-ID: <288644.c1973439397@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1973439397
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is a issue with `vergen` < 8.0.0-beta1 not supporting being run in a directory without a `.git` folder. If we can patch `zluda` to use a newer version we will probably get past the above error. I might try my hands at this next week if no-one else has time to do it.
