From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.9.0 -> 3.10.3
Date: Mon, 13 Jan 2025 22:21:01 +0000
Message-ID: <369808.c2588344129@nixpkgs.nixlore.dev>
In-Reply-To: <369808@nixpkgs.nixlore.dev>
References: <369808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369808#issuecomment-2588344129
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The errors in the nixpkgs-review seem related to remmina only. Freerdp3 can be built successfully.
> 
> Remmina is one of the main consumers of freerdp3. If it doesn't build, we shouldn't merge this PR.

Is there a way to verify that the error is caused by this PR?

Based on the log, it seems that the error is a compiling error in remmina source code rather than a linking error, which may have existed before this PR.
I don't have a darwin machine so not sure how to verify it.
