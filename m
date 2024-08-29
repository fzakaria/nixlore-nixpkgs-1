From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.29.6 -> 3.30.4
Date: Thu, 29 Aug 2024 21:23:50 +0000
Message-ID: <328256.c2319035966@nixpkgs.nixlore.dev>
In-Reply-To: <328256@nixpkgs.nixlore.dev>
References: <328256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328256#issuecomment-2319035966
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/Kitware/CMake/blob/master/Utilities/cmcurl/lib/macos.c#L33 wants to import SystemConfiguration again.
> 
> cc @reckenrode

Depending on how likely this is to make the next cycle or the one after, it should be fine since that’s when the SDK rework is hoped to land. All the frameworks will be available for packages as early as stage 1 in the bootstrap (and stage 0, but there’s no functional compiler at that point).
