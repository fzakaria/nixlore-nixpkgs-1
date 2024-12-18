From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 11:28:44 +0000
Message-ID: <366067.r2511366638@nixpkgs.nixlore.dev>
In-Reply-To: <366067@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#pullrequestreview-2511366638
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for migrating most of the remaining packages using an EOL .NET and reporting these to upstreams!

Most of the main dotnet related changes look good, and since you did some refactors like moving to `finalAttrs`, removing `with lib;`, etc., I left some nits some about general refactor changes. Feel free to ignore if it's too out of scope.
