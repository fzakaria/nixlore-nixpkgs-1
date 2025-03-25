From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: dockerd randomly segfaults
Date: Tue, 25 Mar 2025 23:05:01 +0000
Message-ID: <392815.c2752733992@nixpkgs.nixlore.dev>
In-Reply-To: <392815@nixpkgs.nixlore.dev>
References: <392815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392815#issuecomment-2752733992
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed what I think is the same issue for a few days now. Only noticed it after I set a number of my services not to `restart: no` for unrelated reasons. I suspect this might have happened before without me noticing.
