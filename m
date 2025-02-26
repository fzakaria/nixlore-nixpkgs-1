From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kikit: 1.7.0 -> 1.7.1, use newer `pyproject = true`
Date: Wed, 26 Feb 2025 02:54:56 +0000
Message-ID: <385032.c2683766324@nixpkgs.nixlore.dev>
In-Reply-To: <385032@nixpkgs.nixlore.dev>
References: <385032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385032#issuecomment-2683766324
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Testing with my kicad9 branch shows that openscad is needed in nativeCheckInputs. I'm not sure if that's going to impact this PR.
> 
> Hmm... why am I not seeing that in this branch when I try to build kikit?

It must be a kicad 9 thing in that case, I'll poke around once this gets merged.
