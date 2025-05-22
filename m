From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Thu, 22 May 2025 09:11:11 +0000
Message-ID: <408710.c2900474269@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2900474269
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talked with @alyssais and she’s fine with either of these approaches. The other PR saves a build but is more noise; otherwise they fix the static Darwin case and leave some other things weird. @wolfgangwalther, could you take a look at both of the PR diffs again and pick one to approve? :)
