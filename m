From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: init cosmic modules
Date: Sun, 06 Apr 2025 14:08:22 +0000
Message-ID: <396131.c2781442465@nixpkgs.nixlore.dev>
In-Reply-To: <396131@nixpkgs.nixlore.dev>
References: <396131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396131#issuecomment-2781442465
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re why I merged tests:

Other than the `DISPLAY` variable and handling `cosmic-greeter`, everything else is same for the tests. Hence the idea to handle all 4 test variants (autologin x xwayland) in a single file.
