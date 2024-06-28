From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Fri, 28 Jun 2024 13:03:21 +0000
Message-ID: <320266.r2147943515@nixpkgs.nixlore.dev>
In-Reply-To: <320266@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#pullrequestreview-2147943515
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logic look good to me. I checked whether `installCheckPhase` is disabled for cross builds and that do seem to be the case. 

Some minor nits on my end, and I think an entry into the release notes would do good. :)
