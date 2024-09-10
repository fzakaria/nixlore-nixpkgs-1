From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.elm-extraction: init at 0.1.0
Date: Tue, 10 Sep 2024 14:07:38 +0000
Message-ID: <326305.c2340928471@nixpkgs.nixlore.dev>
In-Reply-To: <326305@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305#issuecomment-2340928471
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! In order to improve user experience, the attribute path of a coq library in `nixpkgs` matches the logical path of said library in coq (the thing that is written between `From` and `Require`). Here the logical of the library that you are adding is `ElmExtraction`: could you please use that name as `pname`, directory, and attribute name? Thanks.
