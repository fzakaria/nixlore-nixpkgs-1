From: "zestsystem" <zestsystem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: init at 0.0.34
Date: Mon, 28 Apr 2025 17:55:19 +0000
Message-ID: <402453.c2836042405@nixpkgs.nixlore.dev>
In-Reply-To: <402453@nixpkgs.nixlore.dev>
References: <402453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402453#issuecomment-2836042405
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested using the default `pkgs.buildGoModule` with golang 1.23 and it worked fine. Are you sure golang go1.24.2 is required?
> 
> https://github.com/opencode-ai/opencode/pull/110/files#diff-245563af9e34754739b12b294f3324c1d42c116ace7ce8735e21dfbc82d8e064R5

I initially wrapped this when this was termai. It required go1.24 back then to build, will apply the changes now :)
