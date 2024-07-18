From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: Remove with lib
Date: Thu, 18 Jul 2024 12:53:22 +0000
Message-ID: <328128.c2236422659@nixpkgs.nixlore.dev>
In-Reply-To: <328128@nixpkgs.nixlore.dev>
References: <328128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328128#issuecomment-2236422659
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very trivial change and makes sense to run on multiple packages that are still following this structure. CC @Aleksanaa who likes to run these kind of fixes treewide.

This alone should cause 0 rebuilds.
