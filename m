From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Potentially unused dependencies
Date: Mon, 07 Apr 2025 18:19:46 +0000
Message-ID: <396870.c2784191772@nixpkgs.nixlore.dev>
In-Reply-To: <396870@nixpkgs.nixlore.dev>
References: <396870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396870#issuecomment-2784191772
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typical false positives: Wayland and X11 stuff (protocols, bindings), documentation dependencies (pandoc & similar)
