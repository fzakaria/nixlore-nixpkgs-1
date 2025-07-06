From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 06 Jul 2025 12:07:35 +0000
Message-ID: <410741.c3041388894@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3041388894
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what ultimately pissed me off is that the author simply took my (and others') code without even attempting to credit us. **That is theft**

They did add a `Co-authored-by` tag with your email address on it, right? Or was that only after the force-push after people pointed it out? I do also recognize that this PR was at least not of good faith though.
https://github.com/user-attachments/assets/9913d4b8-8d67-453e-8d15-0de094da9c58

> If LLM users display this sort of behavior consistently, we might need to forbid the technology being used in Nixpkgs altogether, because frankly nobody deserves to spend time reviewing AI slop, and nobody deserves to have their hard, intellectual work be snatched away unnoticed.

100% agree. That's why I opened up this issue at first. There's enough PRs here already dammit, and indeed most of the time the AI contributions are worth very close to nothing.... It's really upsetting. If someone isn't experienced enough to fix it themselves, I'd rather see someone express their wants/needs/concerns about nixpkgs in an issue and not try to make a PR, than them trying anyways through an LLM and miserably failing. That's just wasting everyone's time.

But also, still, I don't really think it's polite to just point out to the people who are behind these PRs that they are using AI and they should be ashamed of it or something, or tell them to scram, etc. (not accusing you of that but I foresee these discussions getting heated at some point). Rather we should encourage learning instead of making them go back to their LLM so it can make the same mistakes all over again.

A little bit up this thread it was mentioned that the CoC contains a clause about LLM slop, but I don't think this is entirely actionable since I don't think notifying the moderation team scales well enough.
