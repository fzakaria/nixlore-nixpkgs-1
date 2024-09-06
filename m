From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 13:53:09 +0000
Message-ID: <339953.r2286276314@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#pullrequestreview-2286276314
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think someone with more dotnet knowledge should also review, but I'm impressed with the overall direction!

Being able to apply overrides to the deps resolved by `fetch-deps` is a massive improvement, as is getting transitive runtime deps automagically.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
