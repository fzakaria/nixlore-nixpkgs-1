From: "tylergets" <tylergets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network stopped working after switching from unstable to 23.11
Date: Sat, 13 Apr 2024 01:04:41 +0000
Message-ID: <287207.c2052799486@nixpkgs.nixlore.dev>
In-Reply-To: <287207@nixpkgs.nixlore.dev>
References: <287207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287207#issuecomment-2052799486
X-GitHub-Login: tylergets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the same issue without downgrading to stable, I was doing a (routine) rebuild using deploy-rs. Reverting to previous generations results in same issue.

I've attempted
- Wiping /var/lib/NetworkManager state
- Connecting to different interface/ethernet port
- Disabling all other interfaces (docker, containers)

No luck so far, would prefer not to reinstall on this machine so will try again tomorrow.
