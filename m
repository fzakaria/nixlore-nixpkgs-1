From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Thu, 18 Apr 2024 13:25:18 +0000
Message-ID: <290979.c2063864104@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2063864104
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- > I think removing cdi.static and cdi.dynamic attributes that were included in https://github.com/NixOS/nixpkgs/commit/fd464f0543b9b5370b1b3c165462e9f988d038bb and https://github.com/NixOS/nixpkgs/commit/8ba61ebb8acb51bf3d249a10a4671c5aaec7d91d is a better balance

  👍🏻 
- I think a typed option for CDI specs is still warranted. Note that any custom specs in `etc."cdi/..."` that specify "hostPaths" will need to handle `exportReferencesGraph` anyway.
- Needs an `mkRenamedOptionModule` for from `...cdi.dynamic.nvidia` to the new service for unstable users
