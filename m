From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 05:15:22 +0000
Message-ID: <335989.c2297982806@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2297982806
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Adds oama and remove mailctl, because mailctl upstream has been replaced by oama.
> 
> I don't have any context here, but is there something you can link to upstream that officially says `oama` has replaced `mailctl`?

No, just that the `mailctl` repo redirects to the `oama` repo.

> > The code-formatting check failed on the new file in this PR, but when I run nixpkgs-fmt locally on the file, it says it is already formatted.
> 
> I'm vaguely aware that there are two different formatters, both called something like `nixpkgs-fmt`. Are you sure you're using the right one?

I'm using the executable named `nixpkgs-fmt` from the derivation `nixpkgs-fmt`.
