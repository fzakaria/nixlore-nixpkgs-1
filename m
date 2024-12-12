From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: chore use consistent payload form
Date: Thu, 12 Dec 2024 15:21:45 +0000
Message-ID: <363565.c2539270876@nixpkgs.nixlore.dev>
In-Reply-To: <363565@nixpkgs.nixlore.dev>
References: <363565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363565#issuecomment-2539270876
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason not to add that to `lib`?
> 
> ```nix
> mergeTypes = a: b: a.typeMerge b.functor;
> ```

Made a pr for that #364620
