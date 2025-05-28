From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: print config file with line numbers to improve debugging
Date: Wed, 28 May 2025 11:16:38 +0000
Message-ID: <411578.r2874606161@nixpkgs.nixlore.dev>
In-Reply-To: <411578@nixpkgs.nixlore.dev>
References: <411578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411578#pullrequestreview-2874606161
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for getting this started. I do think something like this would be really useful and i tried to do something like it in the past.
But didn't quickly find a good, or elegant, way to only conditionally output the config. And i still would like to see that. Always outputting seems like spamming to me.

Also it's apparently possible to modify the bird.conf via preCheckConfig ... So printing should probably happen after that step.
