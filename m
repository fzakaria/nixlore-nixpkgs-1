From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netexec: fix eval; modernize
Date: Thu, 10 Apr 2025 09:15:20 +0000
Message-ID: <395723.c2792098387@nixpkgs.nixlore.dev>
In-Reply-To: <395723@nixpkgs.nixlore.dev>
References: <395723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395723#issuecomment-2792098387
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to put `netexec = python3Packages.callPackage ../tools/security/netexec { };` in all-packages too.
