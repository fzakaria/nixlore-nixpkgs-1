From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add FSMRMP font package
Date: Thu, 25 Jan 2024 00:54:10 +0000
Message-ID: <277602.c1909168515@nixpkgs.nixlore.dev>
In-Reply-To: <277602@nixpkgs.nixlore.dev>
References: <277602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277602#issuecomment-1909168515
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang - thank you for the review, and sorry it took me a while to get back to addressing your feedback. I've been moving my machines over to NixOS so my main development machine was out of commission :)

I've rebased this, and addressed your feedback. I've run a test build and the package is building correctly. I've also moved the package under `by-name` too in keeping with newer conventions.

I've also updated the hash of the Noto font, as it changed during testing. I'm wondering if this is OK, or if I need to rethink how the font is being fetched to prevent build failures in the future due to the font updating and no longer matching the hash in the package?

Thanks again for your time reviewing this.
