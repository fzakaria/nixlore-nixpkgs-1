From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lv_img_conv
Date: Sat, 08 Jun 2024 08:21:38 +0000
Message-ID: <318122.c2155870571@nixpkgs.nixlore.dev>
In-Reply-To: <318122@nixpkgs.nixlore.dev>
References: <318122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318122#issuecomment-2155870571
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need this package? The original reason I added it was to support building https://github.com/InfiniTimeOrg/InfiniTime . Recently, that project has deprecated `lv_img_conv` and instead uses their own tooling (https://github.com/InfiniTimeOrg/InfiniTime/releases/tag/1.14.0 , *"Replace the node.js tool that convert the images (lv_img_conv) by a custom re-implementation in Python"*), so my use-case for this package has disappeared.

I don't know what is causing this issue, I tried rebuilding the package with the most recent changes from its repo, but no success. I propose to mark this package as broken or remove it.
