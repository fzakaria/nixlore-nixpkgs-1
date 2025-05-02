From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: refactor dependencies more
Date: Fri, 02 May 2025 20:05:25 +0000
Message-ID: <403707.c2848017699@nixpkgs.nixlore.dev>
In-Reply-To: <403707@nixpkgs.nixlore.dev>
References: <403707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403707#issuecomment-2848017699
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this package actually needs the pcre dependecy? While working on https://github.com/NixOS/nixpkgs/issues/356387 I've learned that many packages depend on pcre for no reason.

For this package specifically there's no mention of pcre in the entire upstream codebase or in the build output of this package. Nor does the Fedora package contain it while building (I like to use it as backup reference material)
