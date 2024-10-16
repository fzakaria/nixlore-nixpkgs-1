From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Re-add linux-wallpaperengine
Date: Wed, 16 Oct 2024 07:37:30 +0000
Message-ID: <348135.c2415965888@nixpkgs.nixlore.dev>
In-Reply-To: <348135@nixpkgs.nixlore.dev>
References: <348135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348135#issuecomment-2415965888
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty surprising the entire derivation was removed rather than marked insecure..

The rationale was that the vulnerabilities were pretty bad, and that the entire point of the program was to run user-generated content; and that said content had plenty of surface area to try to exploit those vulnerabilities. It was a "you really shouldn't use this under any circumstances"-type deal. Hence why it was removed.
