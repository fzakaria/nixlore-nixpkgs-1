From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove ineffective capability grants.
Date: Thu, 10 Oct 2024 11:15:24 +0000
Message-ID: <333533.c2404809930@nixpkgs.nixlore.dev>
In-Reply-To: <333533@nixpkgs.nixlore.dev>
References: <333533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333533#issuecomment-2404809930
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Observations:
>
>   - many of the services that work around this disable PrivateUsers conditionally. This is not explicitly exposed and typically a result of setting that service's .port to a privileged value. Having the port number control 2 hardening settings is clearly not the right UX. But out of scope for this PR.

I totally agree. We should at least compile a list of affected modules and open a tracking issue to fix these. Would you like to do that?
