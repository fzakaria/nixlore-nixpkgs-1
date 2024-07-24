From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-binary-wrapper: add cc to propagatedBuildInputs
Date: Wed, 24 Jul 2024 18:36:17 +0000
Message-ID: <311794.c2248669039@nixpkgs.nixlore.dev>
In-Reply-To: <311794@nixpkgs.nixlore.dev>
References: <311794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311794#issuecomment-2248669039
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with this is that the hardening disable flags are not done per platform like the other cc-/bintools-wrapper env vars. (I ran into this with OpenBSD.)
