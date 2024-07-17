From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 17 Jul 2024 22:41:55 +0000
Message-ID: <324693.c2234496411@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2234496411
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is, trusted community members have access to security briefings before the embargo on these is lifted which is handled on invidual bases through the package upstreams e.g. pre-disclosure lists as you mentioned.
> 
Source? I was told that NixOS has been denied access to pre-disclosure lists, such as OpenWall's distros list, as we have no way to build security patches in secret.
> NixOS in general seems very flexible for major changes to be implemented, infrastructure is code and open-source and RFC is usually the way for distribution-wide changes, but i would suggest discussing this on the forums, though i currently don't see any issue from those described to be actionable and feel that you are missunderstanding the nixpkgs's management.
> 
I was told that the current governance issues make it effectively impossible to make any sort of "official" major change. To do something as complex as set up a private build server and rewrite the channel update system to accept these pre-built security patches when the embargo ends would be impossible without an "official" undertaking from NixOS, and the way I understood it, nothing of the sort can be done until the constitutional assembly finishes their work and the security team prepares the infrastructure required to get on the distros list.
> I would prefer the wasted time over missing a major/critical vulnerability and deploying that to potentially thousands of users.
> 
> I don't expect them to learn Nix i expect them to look at the changes to see what is it doing, they don't really need to know Nix to be able to tell what the merge request is doing, i don't expect them to be an expert on Nix to be able to understand potential problems with the implementation of Nix what i care about is if we are missing some critical patches and configuration and why is it important that we do them.
> 
I feel like you're misunderstanding the Xen packaging process. It's hard to build an insecure Xen; just use the latest release and check the dates for any XSA patches that were announced between the last git tag and $CURRENT_DATE. I truly doubt there is a critical vulnerability in a simple package build derivation.

I still feel no need to bother them, but if you would like, you can send a message in their mailing lists or matrix rooms, asking for help. I personally believe that this derivation follows all documented upstream recommendations, however.
> Securing downstream implementation especially one that potentially affects significant amount of Xen users as NixOS is a major distribution is almost always part of the job description for devs who get paid by major companies to work on software.. at least from my experience working on mission critical software, some are assholes who will refuse to help but Open-Source developers like to cooperate together as it quickly becames very disfunctional otherwise.
> 
Uh, no, it most certainly is not part of their job description. Any work they do towards NixOS/nixpkgs comes from their own good will; they will not be paid for their volunteer help here, as it isn't part of their jobs.

Also, I'd like to ask you to avoid using profanities; the Xen people dislike it. Let us keep this a professional environment.
> Additional Note: Open-Source Development is an acadamic discourse as long as you remain on a relevant subject and know how the generic rules of discussing subjects (in general don't be an asshole who forces their opinions on people and stay open-minded and let people contribute to the discussion without restrictions) everyone will be happy to help you.
> 
I hope our discussion hasn't derailed into incivility. If you feel I have been disrespectful, I'd like to assure you it was not my intention.
