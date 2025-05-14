From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Only request maintainer reviews if github.repository_owner is NixOS
Date: Wed, 14 May 2025 09:53:49 +0000
Message-ID: <384244.c2879566125@nixpkgs.nixlore.dev>
In-Reply-To: <384244@nixpkgs.nixlore.dev>
References: <384244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384244#issuecomment-2879566125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for keeping track. I had that PR in the back of my mind, but didn't have the time to find it again.

For the record: I think there is now a significant advantage of conditioning as much as possible on the availability of secrets: This conditioning also works for the `pull_request` events vs the `pull_request_target` events. The former doesn't have secrets, while the latter does.
