From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:47:02 +0000
Message-ID: <311394.r2098742235@nixpkgs.nixlore.dev>
In-Reply-To: <311394@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#pullrequestreview-2098742235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good idea. I think the only thing that really needs some discussion, is what we are going to do about the shellcheck mkdir -p error. Maybe we ignore it by default for now?

Also please remind me in a week or so, that I want to test this on my deployments.
