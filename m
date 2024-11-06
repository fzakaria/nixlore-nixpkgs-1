From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Wed, 06 Nov 2024 15:23:40 +0000
Message-ID: <353863.c2460057478@nixpkgs.nixlore.dev>
In-Reply-To: <353863@nixpkgs.nixlore.dev>
References: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863#issuecomment-2460057478
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenVDB builds fine, the problem is that those dependent packages override OpenVDB in ways that cause it to fail. Aside from the OpenVDB update causing this, it’s more a problem with the downstream packages.
