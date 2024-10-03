From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Removing GHC 8.10
Date: Thu, 03 Oct 2024 21:30:00 +0000
Message-ID: <346214.c2392372336@nixpkgs.nixlore.dev>
In-Reply-To: <346214@nixpkgs.nixlore.dev>
References: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214#issuecomment-2392372336
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might not be that important anymore. I have a feeling that some downstream deps might even already moved away from using it. We need to check. In any case the package itself is not useful so we definitely should consider removing it if it doesn't break too much stuff. Otherwise I would provide patch upstream we can apply - in past I already provided some and upstream was fast to accept them.
