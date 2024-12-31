From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: don't treat absolute paths without known suffix as library
Date: Tue, 31 Dec 2024 11:01:24 +0000
Message-ID: <367206.c2566348918@nixpkgs.nixlore.dev>
In-Reply-To: <367206@nixpkgs.nixlore.dev>
References: <367206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367206#issuecomment-2566348918
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900: I submitted the change from this PR as an [upstream fix](https://codereview.qt-project.org/c/qt/qtbase/+/613683) which has been reviewed and accepted. It is currently in the staging/integration cycle.

I assume it's gonna take a while until an updated Qt version with the patch hits nixpkgs. Should we include the patch from this PR until it does? I converted this from draft PR to a normal PR and rebased onto current staging.
