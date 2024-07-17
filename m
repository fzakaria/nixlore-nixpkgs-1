From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Removal of uneeded argument
Date: Wed, 17 Jul 2024 00:42:09 +0000
Message-ID: <313981.c2232074936@nixpkgs.nixlore.dev>
In-Reply-To: <313981@nixpkgs.nixlore.dev>
References: <313981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-2232074936
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good initiative, but big-change PRs tend not to survive because responsibility for the change is diffuse. Since we have an automated tool for detecting this, what if we rig a GitHub action to run it as part of PR linting, just on the files updated by that PR?
