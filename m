From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creek: init at 0.4.2
Date: Sun, 23 Mar 2025 18:08:48 +0000
Message-ID: <392212.c2746346993@nixpkgs.nixlore.dev>
In-Reply-To: <392212@nixpkgs.nixlore.dev>
References: <392212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392212#issuecomment-2746346993
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for the feedback, I have addressed all of the suggestions.

p.s.: about the zig2nix - my bad, I assumed it would generate nix code following the best practices without really checking out its code twice. I will pull request a change (edit: to zig2nix repo) to refactor `with;` out of the generated nix code.
