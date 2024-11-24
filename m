From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Sun, 24 Nov 2024 18:28:40 +0000
Message-ID: <338769.c2496157123@nixpkgs.nixlore.dev>
In-Reply-To: <338769@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#issuecomment-2496157123
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build on Darwin.
```
/tmp/nix-build-iEDA-0-unstable-2024-10-11.drv-0/iEDA-src-2024-09-10/src/database/basic/geometry/IdbTree.cpp:39:24: error: addition of default argument on redeclaration makes this constructor a default constructor
TreeNode::TreeNode(int type = 0, TreeNode* Parent = 0)
                       ^      ~
/tmp/nix-build-iEDA-0-unstable-2024-10-11.drv-0/iEDA-src-2024-09-10/src/database/basic/geometry/IdbTree.h:58:3: note: previous declaration is here
  TreeNode(int, TreeNode*);        // Constructor
  ^
1 error generated.
```
