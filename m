From: "johnnywalker" <johnnywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Wed, 15 May 2024 00:05:28 +0000
Message-ID: <290346.c2111352188@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#issuecomment-2111352188
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @tomfitzhenry !

>     * Is amazon-init the only consumer of `user-data`? If not, is there risk that existing users rely on passing compressed payloads via user-data, and won't be expecting it to arrive uncompressed?

Great question. I'll take a stab at constraining this to `amazon-init` to avoid any unexpected surprises to existing users.
