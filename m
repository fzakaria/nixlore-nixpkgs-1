From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Mon, 02 Jun 2025 12:49:20 +0000
Message-ID: <412616.c2930542374@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2930542374
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, alright, that is surprising... Upstream changed some libs, but most of those just go stuff covered by the vendor hash part. I'll have to rerun build and VM test and closely monitor what it complains about. I had it running on my own machine (outside VM test) and that seemed to work, but maybe i missed something...
