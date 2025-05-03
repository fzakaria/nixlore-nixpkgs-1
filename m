From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add `versionCheckDontIgnoreEnvironment` parameter
Date: Sat, 03 May 2025 17:43:44 +0000
Message-ID: <403971.c2848728748@nixpkgs.nixlore.dev>
In-Reply-To: <403971@nixpkgs.nixlore.dev>
References: <403971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403971#issuecomment-2848728748
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be great if there was an option to specify a list of environment variables to pass to the version command (e.g. only `HOME`), so you wouldn't have to allow either all or none of them.

Also, it looks like this PR should go to staging :wink:
