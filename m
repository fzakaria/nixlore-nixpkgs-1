From: "JumpIn-Git" <JumpIn-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: temporarily remove broken checks
Date: Wed, 26 Mar 2025 11:19:15 +0000
Message-ID: <393174.c2754064135@nixpkgs.nixlore.dev>
In-Reply-To: <393174@nixpkgs.nixlore.dev>
References: <393174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393174#issuecomment-2754064135
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, imo checks should not be used when packaging a fish plugin; the tests are not for consumers, they are for the dev to test if their changes break anything. right now there doesnt seem to be any advantage to running the tests
