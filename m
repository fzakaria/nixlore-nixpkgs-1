From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.oslo-log: Use a hook to run stestr tests
Date: Sat, 27 Jan 2024 22:43:13 +0000
Message-ID: <284113.c1913356642@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113#issuecomment-1913356642
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice thanks.
> 
> Depends on why it feels to build.

There are tests failures that are not related to switching to stestrCheckHook, it would also be possible to disable those tests.
