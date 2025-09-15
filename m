From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Mon, 15 Sep 2025 06:20:33 +0000
Message-ID: <293498.c3290648002@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3290648002
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh and me had a bit of a conversation thinking about wether an alternative approach would be to provide `darwin.fetchPKG` and `darwin.fetchDMG` functions to provide almost the same drop in package complexity, but without having to explain darwin.installBinaryPackage to everyone. Still just a thought experiment, but never the less an interesting idea. Feedback welcome.
