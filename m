From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Sun, 26 Jan 2025 15:05:09 +0000
Message-ID: <376874.c2614460911@nixpkgs.nixlore.dev>
In-Reply-To: <376874@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#issuecomment-2614460911
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I don't understand why this is the case in this derivation, but there are multiple ways tests are disabled here, even for this same error. You correctly refer to lines 150-160. But the two lines just above my change are ALSO for the same error. So which one is the "better" way? Is it important? It strikes me that perhaps this derivation has to be cleaned up overall.

As for the link to the issue, I am not sure what you mean: the change includes a link to upstream report. (btw previous tests with the same error were disabled without reporting to upstream, sadly.)
