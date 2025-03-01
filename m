From: "joeyh" <joeyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 01 Mar 2025 18:58:14 +0000
Message-ID: <385857.c2692366793@nixpkgs.nixlore.dev>
In-Reply-To: <385857@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#issuecomment-2692366793
X-GitHub-Login: joeyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's any cooincidence that the Terms of Use quotes "Executable Code". The only thing it makes sense that they're quoting is the MPL. Slightly misquoting because that uses "Executable Form".

The MPL does not distinguish builds of firefox made by Mozilla with a build I make myself. It applies to both. So I think it follows that they intend these Terms of Use to apply to all builds of firefox.

Mozilla plans to have firefox display the Terms of Use to users to get them to agree to it (passively by then continuing to use the browser). They mention this plan in their blog:

> And actually asking you to acknowledge it is an important step, so we’re making it a part of the standard product experience starting in early March for new users and later this year for existing ones.

I see no reason to think this will apply only to Mozilla's builds of firefox, or that a user who is using some other build won't be as legally bound by the Terms of Use once they "acknowledge" it.

My best guess is that they will add the Terms of Use to the privacy policy page, which is already displayed to new users in a tab. Followed by later adding code to display it to existing users.
