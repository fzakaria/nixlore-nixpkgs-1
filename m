From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui: 1Password changed the distribution URL and deleted old versions
Date: Wed, 30 Apr 2025 16:46:58 +0000
Message-ID: <402919.c2842619446@nixpkgs.nixlore.dev>
In-Reply-To: <402919@nixpkgs.nixlore.dev>
References: <402919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402919#issuecomment-2842619446
X-GitHub-Login: complexspaces
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, I'm an engineer over at 1Password and just wanted to close the loop for maximum transparency:

The release team investigated this issue earlier this morning after reading through @bdd's support ticket. As far as they can tell, the URLs breaking was the result of accidentally publishing two builds, with different patch numbers, under the same filename by mistake. This error resulted in a bunch of weird side effects in the CDN and backing S3 bucket. Otherwise the distribution infrastructure has not changed like previously mentioned.

Like I mentioned in https://github.com/NixOS/nixpkgs/pull/403083#issuecomment-2842522100, a new release should be out later today for Linux and macOS that won't be tainted by the same problems.
