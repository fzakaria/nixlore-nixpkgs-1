From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payme: 1.2.0 -> 1.2.1
Date: Tue, 26 Mar 2024 16:10:10 +0000
Message-ID: <299210.c2020853078@nixpkgs.nixlore.dev>
In-Reply-To: <299210@nixpkgs.nixlore.dev>
References: <299210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299210#issuecomment-2020853078
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the package, and it works as expected.

There is an [ongoing discussion](https://github.com/jovandeginste/payme/issues/4#issuecomment-2020004099) related to showing the date in the version string. I will add those changes soon, but I am unsure what the nix approach is here. Do we merge this pull request and open a new one with the changes, or do we reject this and do I open a pull request with all the changes?

To be clear, functionally this pull request works, it only does not show the build date in the `payme --version` output.
