From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Fri, 30 May 2025 17:14:50 +0000
Message-ID: <397211.c2922929443@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#issuecomment-2922929443
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben that's because the package needs an attribute to be set (`segger-jlink.acceptLicense = true`) before it will build on any platform.
