From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Wed, 27 Mar 2024 20:36:33 +0000
Message-ID: <276937.r1964709395@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#pullrequestreview-1964709395
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we need to convert the SVG, unless there are some legacy DEs that don't support SVG, but I'd say this should be done, at a minimum:

(EDIT: the PR will also have to be rebased on `master`, as the `--replace-fail` flag was added pretty recently)
