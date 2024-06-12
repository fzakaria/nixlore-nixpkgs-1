From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Wed, 12 Jun 2024 20:40:12 +0000
Message-ID: <318511.c2163860899@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2163860899
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until proven wrong, I do not think any of the bug related to mishandling of unicode has been a showstopper.

I believe the issue linked above is a perfect example of a showstopper, that's why tons of people are applying their dirty hack to circumvent it. https://github.com/search?q=codeName+Vicuna+language%3ANix+&type=code

> Now, about bugs from elsewhere. The lack of preparation from other projects for valid text strings as arbitrary input is not our bug.

While it is reasonable to say that external projects should be prepared to handle a wider range of valid input, it's also important to acknowledge that the specific range of valid input isn't always clear or agreed upon. For instance, many projects initially developed with ASCII only environments in mind might not anticipate or properly handle Unicode characters.

It's technically correct that each project is responsible for managing its own bugs and ensuring their software can handle varying input, good software practice involves ensuring compatibility and integration with other existing systems. If NixOS changing its release codename to contain a unicode character causes another tool to break, it can still be considered as poor user experience or lack of foresight in design, which in the end also hurts NixOS newcomers and normal users.

"not our bug" is a very arrogant and inaccurate way of describing such matter.

@mweinelt Why is this issue closed prematurely without any inputs from @wegank and @Mic92 btw? I believe @wegank picked the name in the first place from the commit log?
