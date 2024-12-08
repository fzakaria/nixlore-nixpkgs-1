From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Sun, 08 Dec 2024 16:46:56 +0000
Message-ID: <339370.c2526214652@nixpkgs.nixlore.dev>
In-Reply-To: <339370@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#issuecomment-2526214652
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I had assumed that was because they were transitively insecure, but I guess I misunderstood.  It must be because of how we're inheriting `meta`.  It should be fixable in that case.
