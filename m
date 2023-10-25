From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 15:34:05 +0000
Message-ID: <262347.c1779547830@nixpkgs.nixlore.dev>
In-Reply-To: <262347@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#issuecomment-1779547830
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @h7x4, feedback addressed along with:

- Added a test for socket-activation
- Cleaned up container test
- Switched to testing live container resource changes instead of rebooting container
