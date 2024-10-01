From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Tue, 01 Oct 2024 05:15:22 +0000
Message-ID: <336183.c2384807293@nixpkgs.nixlore.dev>
In-Reply-To: <336183@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#issuecomment-2384807293
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does not look like something that is or should be often needed

Was planning on also using it to address some of the bubblewrap related FHSenv issues.

I'd like the option to be there if a user chooses to enable it (for example, if it's being run on a workstation with lots of users that are expected to run qgc but don't need full dialout) although I equally understand why a user might not want to have qgroundcontrol run as dialout.

I'll change that option to be default false, if it isn't already, and split the PR into a fix and the securitywrap-enhanced fix + some related fhsenv fixes if I can get them working.
