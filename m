From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kismet: 2022-08 -> 2023-07. disable coconut.
Date: Sun, 12 Nov 2023 01:09:02 +0000
Message-ID: <262454.r1726156318@nixpkgs.nixlore.dev>
In-Reply-To: <262454@nixpkgs.nixlore.dev>
References: <262454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262454#pullrequestreview-1726156318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Considering that coconut was not a part of the prior release (it was added august 2022?), and their release cadence not being any real indication of this being a major release, i only see their switch to JWT tokens as the only technical breaking change here, which is fairly transparent to the user. Should be fine to merge for 23.11

Result of `nixpkgs-review pr 262454` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kismet

Tested a little in the webui. LGTM

Some files in `share/kismet/httpd/css/` are marked executable, could this be fixed?

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
