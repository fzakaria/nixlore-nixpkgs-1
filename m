From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-json: fix tools not being added to the lockfile
Date: Thu, 19 Dec 2024 15:29:36 +0000
Message-ID: <366574.c2554630179@nixpkgs.nixlore.dev>
In-Reply-To: <366574@nixpkgs.nixlore.dev>
References: <366574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366574#issuecomment-2554630179
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we should run `maintainers/scripts/update-dotnet-lockfiles.nix` to look for other problems like this
