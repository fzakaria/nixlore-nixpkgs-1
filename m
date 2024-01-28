From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] CoreFoundation: apply hook to correct platform
Date: Sun, 28 Jan 2024 08:49:56 +0000
Message-ID: <284288.c1913519261@nixpkgs.nixlore.dev>
In-Reply-To: <284288@nixpkgs.nixlore.dev>
References: <284288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284288#issuecomment-1913519261
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Nice! Though imo it would make sense to first do something that doesn't change the inner workings too much so we can backport it to `23.11`. Right now a ton of packages are broken when cross-compiling on that channel. I'm not sure how big of a change your proposal is though. Maybe it's not a big deal.
