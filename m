From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roboenum: init at 0-unstable-2025-06-04
Date: Thu, 10 Jul 2025 18:01:20 +0000
Message-ID: <424051.c3058413520@nixpkgs.nixlore.dev>
In-Reply-To: <424051@nixpkgs.nixlore.dev>
References: <424051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424051#issuecomment-3058413520
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unconvinced of this package meeting the [contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package).

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately.

This is a program that was made by a new GitHub user two months ago. It has zero GitHub stars, zero issues, and zero pull requests. There is not any indication that it is mature.

> Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.

There is no license, I am unsure where you got bsd3 from as that license is not anywhere. Remember copyright defaults to all rights reserved, so without a clear license it is unfree.

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

There are no issues opened, no pull requests, no stars. 

Download stats:
https://pypistats.org/packages/roboenum

Not many, and a large portion of the ones shown are probably just bots scraping PyPI.

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

Who knows. This project is very new.
