From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootspec: generalize the bootspec tooling packaging
Date: Thu, 24 Apr 2025 16:16:37 +0000
Message-ID: <401484.c2828183237@nixpkgs.nixlore.dev>
In-Reply-To: <401484@nixpkgs.nixlore.dev>
References: <401484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401484#issuecomment-2828183237
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just confused / surprised, because the most development we've done on it is update dependencies add a json schema validation tool. We've not really even had external contributions, because the tool basically just does what it does. So I'm just a bit unsure what this is all about.

I don't know how to make it clearer, unfortunately. So let's maybe leave at it? This change does not impact you, in the sense of extra maintenance or functional change once it lands (e.g. no change in the bootspec package).

Happy to clarify further if you want over a real-time chat medium if you need me to, but I am not sure what to explain further.

DeterminateSystems/bootspec is not a vendor neutral avenue. If we had an organization that could shelter it, this would be great, in the meantime, there's none. I am not interested in my systems among other folks who share the same interest as me having a dependency on that repository. We only want to have the possibility while leaving other folks do their own research and pick their own choices. In the future, there might be divergence in the features provided.
