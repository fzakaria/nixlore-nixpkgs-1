From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Mon, 30 Oct 2023 01:37:53 +0000
Message-ID: <263863.c1784343795@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1784343795
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That is very odd. Could you reach out to support with a Diagnostic Report? We're not going to have good ways of analyzing a crash yet, but maybe there are hints in the DR.
> 
> How would I generate one of these reports? 🤔

After you've started 1Password, go to Settings >> Advanced >> Send Diagnostics

This won't include crash dumps, but it will include logs and any stack traces that get into the logs. Engineering may be able to figure something out if the logs show something before the segfault occurs.
