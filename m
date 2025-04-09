From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Wed, 09 Apr 2025 10:41:56 +0000
Message-ID: <384708.c2789231103@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2789231103
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps we should discuss that case in [#383885](https://github.com/NixOS/nixpkgs/issues/383885) ?
> 
👍 
> > When I patch the code (even with something minimal like adding a log message), the output directory structure changes significantly
> 
> When discussing such detailed things, it'd be nice if you could share a branch showing exactly what you're doing, so we can use that as a starting point to confirm what you're seeing and diagnose what might be going on. Stab in the dark: perhaps you're accidentally replacing other patches, instead of 'only' adding yours?

Apologies! That makes sense — I’ll open a draft PR shortly and tag you so you can see. I’ll also move [this conversation](https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2788331720) to [#383885](https://github.com/NixOS/nixpkgs/issues/383885)  to keep everything tidy. Thanks for the suggestion!
