From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Sat, 04 Jan 2025 18:07:09 +0000
Message-ID: <354855.c2571371444@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2571371444
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably outside the scope of this PR, but I would be happy to work on some unvendoring following #171934 or #187016, with the caveat that I don't have a Darwin machine to build on so not sure how I'd get that working.

(Likewise, I don't love disabling the pydicom tests as I've been trying to enable more tests in the medical imaging ecosystem, but again don't actually use these arches.)
