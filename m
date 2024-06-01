From: "Hornwall" <Hornwall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] beyond-identity: 2.60.0-0 -> 2.97.0-0
Date: Sat, 01 Jun 2024 20:03:45 +0000
Message-ID: <316493.c2143568293@nixpkgs.nixlore.dev>
In-Reply-To: <316493@nixpkgs.nixlore.dev>
References: <316493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316493#issuecomment-2143568293
X-GitHub-Login: Hornwall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use beyond identity to authenticate to various services at a new job I recently started. The version of this package in the repositories did not work, I was able to install a key but it would not let me authenticate with any service. I did a local fork and got it working with a newer version and the removal of the change to the polkit policy so I decided to contribute it upstream.
