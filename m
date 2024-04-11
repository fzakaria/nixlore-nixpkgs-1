From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix venv creation in Python environments
Date: Thu, 11 Apr 2024 13:18:40 +0000
Message-ID: <297628.c2049677533@nixpkgs.nixlore.dev>
In-Reply-To: <297628@nixpkgs.nixlore.dev>
References: <297628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297628#issuecomment-2049677533
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cwp this PR got reverted because of the broken `sed` unwrapping, can you clarify if you are planning on trying to fix this again? No pressure/expectations, just asking so that this doesn't get lost in limbo, and we don't step on each other's toes.
