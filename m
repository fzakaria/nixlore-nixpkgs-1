From: "elisesouche" <elisesouche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makehuman: init at 1.2.0
Date: Sun, 03 Mar 2024 13:56:09 +0000
Message-ID: <292827.c1975172400@nixpkgs.nixlore.dev>
In-Reply-To: <292827@nixpkgs.nixlore.dev>
References: <292827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292827#issuecomment-1975172400
X-GitHub-Login: elisesouche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you remove it from `pkgs/by-name`? (New packages should be added there.)

That's where I put initially and it worked, but a [test](https://github.com/NixOS/nixpkgs/actions/runs/8124216437/job/22205457683) failed ("Check pkgs/by-name / check (pull_request_target)")
 
Since this uses libsForQt5, I followed [the Category Hierarchy doc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#category-hierarchy): "The category hierarchy may still be used for packages that should be imported using an alternate callPackage, such as python3Packages.callPackage or libsForQt5.callPackage"
