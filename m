From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Fri, 16 Aug 2024 14:08:06 +0000
Message-ID: <334269.c2293580050@nixpkgs.nixlore.dev>
In-Reply-To: <334269@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#issuecomment-2293580050
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... OHHHH i regressed cross compilation while fixing musl at the last minute after discovering they didn't implement a close_range wrapper while doing that exact testing. ok that's my own fault combined with some somewhat bad meson docs.

do y'all want me to roll a 2.91.1 release about this one line build change that fixes cross? I'm inclined to think it is appropriate because people using the overlay would need this fix to build cross as well. it'll take an hour or two but is probably the right thing to do.
