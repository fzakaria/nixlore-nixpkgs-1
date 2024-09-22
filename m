From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Sun, 22 Sep 2024 18:56:03 +0000
Message-ID: <342670.c2366916890@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2366916890
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes ended up being quite a bit different than the original pull request. I can either pull out `nugetConfig` or continue working on this to add that as search urls to be used with `fetch-nupkg`. At this time, it is only pulling from `nuget.org` with no way to specify alternatives. Using the `nuget.config` files will mean each directory from the root of the downloaded source to the folder the project is in will need to be searched for a file, case insensitive, named `nuget.config` overriding the sources as you get closer to the project file.
