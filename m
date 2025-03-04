From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to lib.cmakeBool and lib.cmakeFeature
Date: Tue, 04 Mar 2025 09:59:49 +0000
Message-ID: <386865.c2696898763@nixpkgs.nixlore.dev>
In-Reply-To: <386865@nixpkgs.nixlore.dev>
References: <386865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386865#issuecomment-2696898763
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, i filtered for cases where cmakeBool are not true or false, the new diff went from 220 affected files to 24
