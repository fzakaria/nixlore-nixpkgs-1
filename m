From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: remove bundled libpng
Date: Tue, 21 May 2024 08:16:16 +0000
Message-ID: <313250.c2122037809@nixpkgs.nixlore.dev>
In-Reply-To: <313250@nixpkgs.nixlore.dev>
References: <313250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313250#issuecomment-2122037809
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably put
```
fixes #251148
```
into the commit message, the PR description, or both, so that merging this will close the bug report. (Or do you expect this change to fix the reported problem only for some cases, but not all?)
