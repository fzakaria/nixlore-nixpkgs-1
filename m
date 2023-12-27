From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Brave policy configuration separable from Chromium policy configuration
Date: Wed, 27 Dec 2023 12:51:01 +0000
Message-ID: <268834.c1870279089@nixpkgs.nixlore.dev>
In-Reply-To: <268834@nixpkgs.nixlore.dev>
References: <268834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268834#issuecomment-1870279089
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that not only splitting brave, but splitting the policy management of Google Chrome itself would be beneficial.
My use case: use an ungoogled-chromium locked down for general use, and a Google Chrome for logged services.
In order to do that, those two would have to be handled separately too.
