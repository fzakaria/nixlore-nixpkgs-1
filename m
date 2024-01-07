From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: reorganize everything, use common updater scripts, actually update
Date: Sun, 07 Jan 2024 00:15:58 +0000
Message-ID: <277526.c1879888732@nixpkgs.nixlore.dev>
In-Reply-To: <277526@nixpkgs.nixlore.dev>
References: <277526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277526#issuecomment-1879888732
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, dammit. It's not the splicing that gets you, it's the `callPackage` - it's trying to override the `early-access/default.nix` function now. I guess we can replace that with an `import` to make it not do that...
