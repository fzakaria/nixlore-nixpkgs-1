From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] adns: Remove defunct ftp server from source list
Date: Thu, 25 Apr 2024 14:41:25 +0000
Message-ID: <306737.r2022716951@nixpkgs.nixlore.dev>
In-Reply-To: <306737@nixpkgs.nixlore.dev>
References: <306737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306737#pullrequestreview-2022716951
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Personal opinion, going with my gut feeling here: I think that switching to the git repository is an overreaction. The take away from the "xz debacle" should not be to no longer trust upstream tarballs in my opinion, but to instead on a larger scale care about mental health and fair compensation in the open source community.

With regards to this PR specifically, I don't think a mass rebuild is warranted because of a broken/defunct FTP server, and just removing that line is significantly less intrusive. If we do indeed decide to switch to the git repo instead of a release tarball, this PR should probably be targeted at the staging branch instead of master (see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging).
