From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2: shellcheck fixes
Date: Mon, 14 Oct 2024 09:03:01 +0000
Message-ID: <340489.c2410516649@nixpkgs.nixlore.dev>
In-Reply-To: <340489@nixpkgs.nixlore.dev>
References: <340489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340489#issuecomment-2410516649
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh this actually broke SSH access for our AWS images.   I wish I was tagged for review on this. I would've tested it.   I am marked as maintainer for `amazon-image` but apparently not for `ec2-data`.  I'll make a PR to make sure I get tagged
