From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-json: fix tools not being added to the lockfile
Date: Thu, 19 Dec 2024 18:28:05 +0000
Message-ID: <366574.c2555511104@nixpkgs.nixlore.dev>
In-Reply-To: <366574@nixpkgs.nixlore.dev>
References: <366574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366574#issuecomment-2555511104
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I don't quite understand how ofborg & nixpkgs-review reported no packages had changed if there was an issue?

 They don't report changes on the output of `fetch-deps` and we don't have any tests for it either.
Maybe it'd be a good idea to implement some in the future
