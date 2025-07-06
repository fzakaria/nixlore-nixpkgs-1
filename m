From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 06 Jul 2025 11:13:58 +0000
Message-ID: <410741.c3041327084@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3041327084
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #422452 is unfortunately the type of AI-generated slop PR we'll come to see now. The thing that infuriates me (and other people participating in that thread) is that people who use LLMs can manage to sound *extremely* apologetic and cooperative despite producing no significantly better results and ultimately wasting everyone's time. It's manipulative, really — since the AI will keep begging you to review its "changes" despite the fact the output remains terrible.

Therefore I wonder — is it maybe worth it to have a blanket NACK towards any PR in which either the verbal interactions or the code itself showed signs of being produced by an LLM?

I hate to generalize, but all Nix code I've seen that were produced by LLMs are, frankly, kinda shit, and in the case of #422452 what ultimately pissed me off is that the author simply took my (and others') code without even attempting to credit us. **That is theft.** If LLM users display this sort of behavior consistently, we might need to forbid the technology being used in Nixpkgs altogether, because frankly nobody deserves to spend time reviewing AI slop, and nobody deserves to have their hard, intellectual work be snatched away unnoticed.
