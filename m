From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add evilginx2 package version 3.3.0 for phishing framework
Date: Tue, 22 Jul 2025 17:12:04 +0000
Message-ID: <378877.c3103927055@nixpkgs.nixlore.dev>
In-Reply-To: <378877@nixpkgs.nixlore.dev>
References: <378877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378877#issuecomment-3103927055
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
You should apply the commit conventions of nixpkgs ( https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions ). For example, here, you want to add a package, therefore your commit *and* PR should be something like `evilginx2: init at 3.3.0`

I advise you rebase your commits to follow this convention, and change the title of your PR :)

Also, this package has not been maintained since at least 6 months, and the last release is from more than 1 year ago. I have no idea If it would be a good idea to merge this inside Nixpkgs.
