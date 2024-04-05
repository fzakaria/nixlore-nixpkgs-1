From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] box2d: multiple changes
Date: Fri, 05 Apr 2024 12:29:01 +0000
Message-ID: <301474.c2039671838@nixpkgs.nixlore.dev>
In-Reply-To: <301474@nixpkgs.nixlore.dev>
References: <301474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301474#issuecomment-2039671838
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Well, I've tried adding it in - let's see what happens.

Let's squash the commits when it's all done.

If we mark it broken, that will break libreoffice on darwin despite it *actually* not using box2d but instead building a vendored version.
