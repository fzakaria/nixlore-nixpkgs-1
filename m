From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Wed, 09 Apr 2025 07:11:37 +0000
Message-ID: <384708.c2788570337@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2788570337
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PyQt5 is behaving strangely though

perhaps we should discuss that case in https://github.com/NixOS/nixpkgs/issues/383885 ?

> When I patch the code (even with something minimal like adding a log message), the output directory structure changes significantly

When discussing such detailed things, it'd be nice if you could share a branch showing exactly what you're doing, so we can use that as a starting point to confirm what you're seeing and diagnose what might be going on. Stab in the dark: perhaps you're accidentally replacing other patches, instead of 'only' adding yours?
