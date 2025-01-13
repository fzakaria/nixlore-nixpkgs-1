From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Veloren on Darwin
Date: Mon, 13 Jan 2025 17:51:14 +0000
Message-ID: <372702.c2587788548@nixpkgs.nixlore.dev>
In-Reply-To: <372702@nixpkgs.nixlore.dev>
References: <372702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372702#issuecomment-2587788548
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting darwin is just a matter of figuring out which runtime libraries have to be added to the wrapper.
The problem is that upstream is *very* stubborn on using shiny unstable features that break every couple of months.
