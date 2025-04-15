From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 19:40:10 +0000
Message-ID: <398722.c2807294032@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#issuecomment-2807294032
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The finalAttrs pattern is considered good practice now days. Mainly because it interacts better with overrides. There has been slow migration from rec to finalAttrs throughout nixpkgs.
