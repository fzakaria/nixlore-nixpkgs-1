From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Sat, 02 Aug 2025 14:28:44 +0000
Message-ID: <421047.r3081059072@nixpkgs.nixlore.dev>
In-Reply-To: <421047@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#pullrequestreview-3081059072
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The first commit of this update looks good. I think the second commit should be a separate PR, since it breaks a bunch of packages. 

See Issue #358845 which tracks the packages that need updating if Gradle 7 is removed.
