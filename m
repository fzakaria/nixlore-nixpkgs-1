From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Thu, 18 Dec 2025 00:17:51 +0000
Message-ID: <350410.c3667676897@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-3667676897
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something looks a little strange:

https://github.com/NixOS/nixpkgs/pull/445791 was merged but has a CI build for darwin that still hasn't started and that would likely fail if it ran due to failing tests as per above. I'm also hitting this issue on 25.11.

https://github.com/NixOS/nixpkgs/runs/51233385998
