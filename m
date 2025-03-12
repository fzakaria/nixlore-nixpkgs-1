From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Wed, 12 Mar 2025 10:11:09 +0000
Message-ID: <388166.c2717346020@nixpkgs.nixlore.dev>
In-Reply-To: <388166@nixpkgs.nixlore.dev>
References: <388166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166#issuecomment-2717346020
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forced pushed your requested change. I can confirm this work with my dumb experimental setup (fetch with `forceFetchGit` or not, against `master` and against this branch).
As you stated this is far from ideal and real integration would be required to cover all the possible cases (and there seems to be many!)
Thank you for your time
