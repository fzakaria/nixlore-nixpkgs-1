From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: automatic version switching prevents multiple versions being available at the same time
Date: Sun, 02 Feb 2025 15:28:59 +0000
Message-ID: <378786.c2629441104@nixpkgs.nixlore.dev>
In-Reply-To: <378786@nixpkgs.nixlore.dev>
References: <378786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378786#issuecomment-2629441104
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'd like to also rename `GE-Proton` in the manifest to `Proton-GE` (or something similar)

I find that personally a bit confusing, as this is how upstream actually calls the tool and as we are not building it on our own and just reship, it feels wrong to me to re-label it.
See the original `compatibilitytool.vdf` that is shipped in the zip. 
I know we remove the versioning for UX, but that is IMHO less invasive then renaming it on default.
