From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: `## devspec` for machine readable development/maintenance metadata
Date: Fri, 26 Apr 2024 14:31:06 +0000
Message-ID: <306506.c2079512195@nixpkgs.nixlore.dev>
In-Reply-To: <306506@nixpkgs.nixlore.dev>
References: <306506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306506#issuecomment-2079512195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The lines after are `s/^# /  /` and parsed as yaml, until `# ---` is encountered or a line that doesn't start with `#`

we should limit that to a very limited subset of yaml, like only lists of strings. Otherwise we might run into subtle differences between yaml 1.1 and 1.2 or some other less fun parsing things.
