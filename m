From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: mark insecure due to CVE-2024-42025
Date: Sat, 07 Sep 2024 19:39:31 +0000
Message-ID: <340341.c2336416860@nixpkgs.nixlore.dev>
In-Reply-To: <340341@nixpkgs.nixlore.dev>
References: <340341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340341#issuecomment-2336416860
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `knownVulnerabilities` makes sense here? At least for the 24.05 backport.
