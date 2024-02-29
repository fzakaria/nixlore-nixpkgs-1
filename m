From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `dockerTools.buildImageWithNixDb` reproducible
Date: Thu, 29 Feb 2024 11:50:05 +0000
Message-ID: <289840.c1970972227@nixpkgs.nixlore.dev>
In-Reply-To: <289840@nixpkgs.nixlore.dev>
References: <289840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289840#issuecomment-1970972227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought you wanted to add a test case or assertion.
I'd be okay to merge this without one, because nothing critical depends on it, and it wouldn't "prove" reproducibility anyway.
The most realistic failure mode, a change to the store db format and/or schema, would already be caught by the test suite, so I'm not too concerned.
