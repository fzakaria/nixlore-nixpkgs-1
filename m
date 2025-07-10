From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 10 Jul 2025 23:00:43 +0000
Message-ID: <418473.c3059448284@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3059448284
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that firefox works for me, but I actually started using the Floorp Flatpack in the meantime. For some reason it works for me while the regular distribution does not.

That's because:
- [flathub packages floorp from the official binaries](https://github.com/flathub/one.ablaze.floorp/blob/627358cd3c68377a0a8f894d46d3d36f15790fc1/one.ablaze.floorp.yml#L153)
- Which, at time of writing, [don't use LTO](https://github.com/Floorp-Projects/Floorp-runtime/blob/3a69a9826f34fb44de9f6d010c9db721119135cd/.github/workflows/mozconfigs/linux64.mozconfig)
