From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Mar 2025 02:15:47 +0000
Message-ID: <387072.c2699573971@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2699573971
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is room for legitimate improvements, but the majority of nits we mentioned do not really improve things in a particularly meaningful way. Our contributors should not spend their time being a bad animated paperclip (linter), and should instead do something useful in their reviews like looking for helpers that should be used.

Even with the helpers though there's inconsistency. I know I've gotten an annoying review suggesting to use optionals instead of optional, advice which is probably reasonable but is written down nowhere.

I'm okay with annoying contributors a bit with a linter, as long as the experience is uniform and the feedback cycle is fast. Currently the lack of real linter for trivial things empowers wasting contributors' time both for the submitter, who doesn't get an adequate explanation or idea whether the suggestion is blocking, and who has a horrible feedback cycle, and the reviewer who has to keep writing the same stuff over and over.
