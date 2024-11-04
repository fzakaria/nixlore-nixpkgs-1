From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Mon, 04 Nov 2024 22:49:06 +0000
Message-ID: <352221.c2455859253@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2455859253
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hitting github rate limits with this branch
> 
> ```
> E1104 19:45:57.155501   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-pkgA/releases/latest, try again in 59m58.844528s. You can set GITHUB_TOKEN to make an authenticated request with a higher ra>
> E1104 19:45:57.157077   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-TestLanguage/releases/latest, try again in 59m58.842938s. You can set GITHUB_TOKEN to make an authenticated request with a h>
> E1104 19:45:57.159455   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-pkgA/releases/tags/v1.0.0, try again in 59m58.840573s. You can set GITHUB_TOKEN to make an authenticated request with a high>
> E1104 19:45:57.159497   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-TestLanguage/releases/latest, try again in 59m58.840515s. You can set GITHUB_TOKEN to make an authenticated request with a h>
> E1104 19:45:57.159920   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-pkgA/releases/tags/v1.0.0, try again in 59m58.840092s. You can set GITHUB_TOKEN to make an authenticated request with a high>
> E1104 19:45:57.167416   56647 plugins.go:484] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-TestLanguage/releases/latest, try again in 59m58.832606s. You can set GITHUB_TOKEN to make an authenticated request with a h>
> panic: test timed out after 10m0s```
> ```

I've been facing this as well but I'm not sure what we should do except for disabling most tests.
