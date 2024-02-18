From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: don't login if image exists locally
Date: Sun, 18 Feb 2024 03:49:08 +0000
Message-ID: <288215.c1950927718@nixpkgs.nixlore.dev>
In-Reply-To: <288215@nixpkgs.nixlore.dev>
References: <288215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288215#issuecomment-1950927718
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I misunderstood you! What you're saying is changing the order or the check and the login command because people might use `--pull=always` flag.
I can do that and add the comment, but do you think it's better to make this an option like my comment above?
