From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: add Darwin support
Date: Sat, 09 Dec 2023 19:28:01 +0000
Message-ID: <273080.c1848641341@nixpkgs.nixlore.dev>
In-Reply-To: <273080@nixpkgs.nixlore.dev>
References: <273080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273080#issuecomment-1848641341
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd rather have this go to staging and have a clean / more maintainable derivation for the future, rather than accumulating hacks like this to try and reduce rebuilds. I'm not 100% against your suggestion, but I don't think that in the case of this PR specifically anything warrants *not* going through staging.
