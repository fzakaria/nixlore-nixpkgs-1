From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite 2025.2.3 -> 2025.4.2, add yechielw as a maintainer
Date: Mon, 12 May 2025 07:55:27 +0000
Message-ID: <406090.c2871290469@nixpkgs.nixlore.dev>
In-Reply-To: <406090@nixpkgs.nixlore.dev>
References: <406090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406090#issuecomment-2871290469
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zeshi09 for the input, iv'e modified the PR to point to stable
regarding splitting the package, I think it makes sense: overrides are good for minor tweaks like color veriants. etc. but burp community and pro are two separate binaries, so providing seporate pnames simplifies usage and avoids unnecessary complexity.
