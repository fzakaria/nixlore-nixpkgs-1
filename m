From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 23 Sep 2024 04:16:42 +0000
Message-ID: <339197.c2367206919@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2367206919
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, is this a draft because of the `versionCheckHook` failing?

Yes. It it builds for me (locally) and I also integrated your remarks. Thanks again! The PR is ready from my point of view. I'll keep it as a draft for some time (this week?) since I'd like to test it more (using my local machine). I've had issues before (with docker, see above) that I only realized when actually using the package. I'd like to make sure it works at least for my use case.

Here is the last [diff](https://github.com/NixOS/nixpkgs/compare/66af0620ac211527d64a03dbbf957b52008613a4..f71f792df4d74eff19479323965cdee0e5635d50), btw.
