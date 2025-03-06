From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Thu, 06 Mar 2025 00:44:22 +0000
Message-ID: <380683.c2702421999@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2702421999
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Working on running the tests for this latest version now](https://github.com/Rhys-T/nur-packages/actions/runs/13686124269/job/38269823437), but I _think_ I've finally got it ready at this point…?

**Edit**: Thought it had failed again, but it's just the Cachix push step choking on the (intentionally) broken symlinks. I think the hook tests themselves are working now!
