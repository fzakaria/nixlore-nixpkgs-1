From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Sun, 24 Nov 2024 07:55:52 +0000
Message-ID: <357718.c2495859724@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#issuecomment-2495859724
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @gepbird. Is this Ofborg queued test delay normal? I understand that there may be a shortage of Apple Silicon test machines but I'm not sure what is a reasonable time to wait, or if I should just run another commit/push to force a new Ofborg test run? Thanks!
> 
> ```
> OfBorg / cloudquery, cloudquery.passthru.tests on aarch64-darwin
> Started 2d 53m 58s ago
> ```

Yes, that is normal. If you really want to test it on darwin you can ping someone that has a darwin machine (I don't) and hope they respond. I'm not sure if pinging the entirety of darwin maintainers is a good idea but its an option.

Or you can skip testing it on darwin and hope it works, if people will be using this package on darwin and find some issues they will open a PR or an issue. Personally I don't push darwin testing for packages I maintain, but co-maintainers testing it on darwin is always a plus.
