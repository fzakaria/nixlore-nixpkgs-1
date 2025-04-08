From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: add nuget.org as a package source when there is no <clear/>
Date: Tue, 08 Apr 2025 14:52:38 +0000
Message-ID: <367544.c2786722905@nixpkgs.nixlore.dev>
In-Reply-To: <367544@nixpkgs.nixlore.dev>
References: <367544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367544#issuecomment-2786722905
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fetched all the lockfiles before and after this change, and they were all identical, with no new failures.  I'll attempt to backport this, since it may impact package updates.
