From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Tue, 07 May 2024 13:20:38 +0000
Message-ID: <309084.r2043155684@nixpkgs.nixlore.dev>
In-Reply-To: <309084@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#pullrequestreview-2043155684
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I think this is a simple way to start building this out. Similar to Emily, I have my own consul connect module. You can see it [here](https://codeberg.org/adamcstephens/stop-export/src/commit/3ee47b0efa462751336bc8b9f0af0eac30af997a/services/consul/default.nix), but for multiple reasons I wouldn't submit it as-is.

I would prefer this to be tested before being merged. Can you extend the consul test suite to also test that a service is correctly registered with this?
