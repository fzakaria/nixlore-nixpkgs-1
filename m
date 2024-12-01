From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Sun, 01 Dec 2024 14:33:41 +0000
Message-ID: <358025.c2509795461@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2509795461
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just think it's the wrong way to fix the `nixfmt-check` problem.  JSON _might_ be the right tool for the job, but that's not really why we're choosing it.  We're choosing it because it's not checked.  If someone decides to add json formatting and checks, we'll be right back in the same place.

I think it would be better to just make `fetch-deps` format the files.  Some packages already do this in their update scripts.
