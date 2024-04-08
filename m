From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build after disablement of OpenSSH DSA keys
Date: Mon, 08 Apr 2024 01:32:29 +0000
Message-ID: <302348.c2041710488@nixpkgs.nixlore.dev>
In-Reply-To: <302348@nixpkgs.nixlore.dev>
References: <302348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302348#issuecomment-2041710488
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use patch from upstream instead?

Nothing is merged yet, and upstream has indicated they will not accept the patch as-is. So what’s in the upstream MR will change, and fetching from mutable URLs can be confusing.

> Darwin builds are broken, is it related?

Darwin build is broken due to failing dependencies. This issue probably does also affect Darwin, but the failure is hidden.
