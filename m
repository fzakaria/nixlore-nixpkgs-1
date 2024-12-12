From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab: 17.6.1 -> 17.6.2
Date: Thu, 12 Dec 2024 06:02:53 +0000
Message-ID: <364319.c2537890072@nixpkgs.nixlore.dev>
In-Reply-To: <364319@nixpkgs.nixlore.dev>
References: <364319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364319#issuecomment-2537890072
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build gitlab gitlab.passthru.tests
@ofborg test gitlab
