From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 13:49:44 +0000
Message-ID: <416808.c2976743766@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976743766
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to add more context nicely... but it wouldn't really help in this specific case. The problem is simple and stupid: All PRs download their artifacts to the exact same location `comparison/`...

This means they overwrite each other and just happen to be reading an incomplete file while it's being saved.
