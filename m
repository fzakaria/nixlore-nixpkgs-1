From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.0.0 -> 6.1.0, enable non-LTS testing
Date: Thu, 09 May 2024 14:10:43 +0000
Message-ID: <310341.c2102739749@nixpkgs.nixlore.dev>
In-Reply-To: <310341@nixpkgs.nixlore.dev>
References: <310341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310341#issuecomment-2102739749
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to also verify LTS tests given the changes to testing. With the actual attribute...

@ofborg build incus-lts.passthru.tests
