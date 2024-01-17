From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nomad: nomad_1_6 -> nomad_1_7, nomad_1_7: 1.7.2 -> 1.7.3. nomad_1_6: 1.6.5 -> 1.6.6, nomad_1_5: 1.5.12 -> 1.5.13, nomad_1_4: remove
Date: Wed, 17 Jan 2024 16:23:48 +0000
Message-ID: <281424.c1896156684@nixpkgs.nixlore.dev>
In-Reply-To: <281424@nixpkgs.nixlore.dev>
References: <281424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281424#issuecomment-1896156684
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks - we've usually not added aliases about nomad version removals, or release notes in fact, but I think that was probably a mistake - thanks for doing that!

Small nit for the message: `nomad_1_4 is no longer supported upstream. You can switch to using a newer version of the nomad package, or revert to older nixpkgs if you cannot upgrade` or something along those lines.

I don't think this warrants a release note, but the update to Nomad 1.7 as default probably does - even if there's a decent chance 1.8 will be the default by May :slightly_smiling_face:
