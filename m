From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird{,-unwrapped}: drop
Date: Fri, 25 Oct 2024 19:29:50 +0000
Message-ID: <351205.r2396239364@nixpkgs.nixlore.dev>
In-Reply-To: <351205@nixpkgs.nixlore.dev>
References: <351205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351205#pullrequestreview-2396239364
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not blocking, just a suggestion to clean up something that was specifically introduced for betterbird a few weeks ago:

We should probably revert b4a69dcb47db8026496ef128a2962dd17996f67f, which was needed for febd2e6c309275008c946c73d758398c84137844 as well.
Both commits were part of #344071.
