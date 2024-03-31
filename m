From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Sun, 31 Mar 2024 17:23:49 +0000
Message-ID: <297212.c2028832879@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2028832879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hook under cudaPackages actually is "free"?

I'm aware, but I'm talking about eval usage of other "free" programs which use the hook. They will get eval errors if they used the old hook location.
