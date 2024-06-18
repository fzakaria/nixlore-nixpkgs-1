From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 13:28:30 +0000
Message-ID: <320698.c2176105659@nixpkgs.nixlore.dev>
In-Reply-To: <320698@nixpkgs.nixlore.dev>
References: <320698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698#issuecomment-2176105659
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating.

> not in the documentation yet

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

> ## Commit conventions
> 
> - Make sure you read about the [commit conventions](../CONTRIBUTING.md#commit-conventions) common to Nixpkgs as a whole.
> 
> - Format the commit messages in the following way:
> 
>   ```
>   (pkg-name): (from -> to | init at version | refactor | etc)
> 
>   (Motivation for change. Link to release notes. Additional information.)
>   ```
> 
>   Examples:
> 
>   * nginx: init at 2.0.1
>   * firefox: 54.0.1 -> 55.0
> 
>     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/

This looks fine to me now, but not sure of a good way to verify that this solves the original issue, as I don't use the software
