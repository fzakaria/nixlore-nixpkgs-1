From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Sun, 31 Mar 2024 15:18:28 +0000
Message-ID: <297212.c2028795267@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2028795267
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would work if everything was gated behind config.cudaSupport, but there was likely free usages of the hook somewhere.

The hook under `cudaPackages` actually is "free"?

> Any warning emitted during ofborg eval will be a failure.

We didn't have to add the warning right away, we could start with just an `inherit`
