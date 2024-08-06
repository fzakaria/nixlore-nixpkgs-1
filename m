From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bokeh: 3.5.0 -> 3.5.2
Date: Tue, 06 Aug 2024 18:00:25 +0000
Message-ID: <332613.r2221934641@nixpkgs.nixlore.dev>
In-Reply-To: <332613@nixpkgs.nixlore.dev>
References: <332613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332613#pullrequestreview-2221934641
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`repo = pname` should be replaced with `repo = "bokeh"`: #277994 

Please patch out setuptools-git-versioning and move setuptools to `build-system`.
