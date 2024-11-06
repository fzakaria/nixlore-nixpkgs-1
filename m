From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Wed, 06 Nov 2024 07:56:45 +0000
Message-ID: <353863.c2458932201@nixpkgs.nixlore.dev>
In-Reply-To: <353863@nixpkgs.nixlore.dev>
References: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863#issuecomment-2458932201
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that would explain, in fact this failure occurs during the build of orca-slicer which is a fork of bambu-studio AFAICT...

Good catch @2403772980ygy!

**EDIT**: Apart from @zhaofengli, I'm just also adding the other orca-slicer maintainers.
@ovlach @pinpox
