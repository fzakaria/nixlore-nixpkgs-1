From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Wed, 08 Nov 2023 22:18:05 +0000
Message-ID: <266284.r1721372497@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284#pullrequestreview-1721372497
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I we are making a breaking change I'd even change the option names to `privateSshKeyFile` or something like that. A lot of modules have `*file` as name for options that represent a path to a secret. Also, changing the option to accept a string, while maybe more correct because it doesn't involve a transformation, is probably less clear for the user trying to understand what the option does. At least, the type path conveyed the meaning that the user should enter the path to a file here.
