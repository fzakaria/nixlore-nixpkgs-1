From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus ("The requested URL returned error: 403")
Date: Fri, 07 Jun 2024 13:56:22 +0000
Message-ID: <313548.c2154900280@nixpkgs.nixlore.dev>
In-Reply-To: <313548@nixpkgs.nixlore.dev>
References: <313548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313548#issuecomment-2154900280
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same problem here, I guess they are doing some browser validation now. Changing user agent does not help (doesn't matter wget or curl). Using `requireFile` seems like the only solution if they are far too much against the idea of automated downloading.

I agree with this idea.
