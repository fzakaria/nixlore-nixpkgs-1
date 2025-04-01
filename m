From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab: 6.1.1 -> 2025.0.0
Date: Tue, 01 Apr 2025 09:36:35 +0000
Message-ID: <394823.c2768771940@nixpkgs.nixlore.dev>
In-Reply-To: <394823@nixpkgs.nixlore.dev>
References: <394823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394823#issuecomment-2768771940
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to unbreak the build in another PR by setting ` dontCheckForBrokenSymlinks = true;`, while we are waiting for a solution for the issues with latest version.

https://github.com/NixOS/nixpkgs/pull/395127
