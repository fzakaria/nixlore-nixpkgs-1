From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scs: fix build; 3.2.3 -> 3.2.4
Date: Sat, 18 Nov 2023 14:34:12 +0000
Message-ID: <268178.c1817524841@nixpkgs.nixlore.dev>
In-Reply-To: <268178@nixpkgs.nixlore.dev>
References: <268178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268178#issuecomment-1817524841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That might be a good thing to propose upstream, if you're interested.

proposed -- doesn't work with their CI for some reason. I was hoping dependency would fall back to find_library, but it doesn't seem to.
