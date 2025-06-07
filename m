From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Sat, 07 Jun 2025 14:20:01 +0000
Message-ID: <411848.c2952540841@nixpkgs.nixlore.dev>
In-Reply-To: <411848@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#issuecomment-2952540841
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, apologies for the delay, and thanks for the thoughtful review! I reworked this PR to instead just download the release binary provided by Capa. The reason being, is that if you install via Python as I did originally, the signatures and rules for Capa aren't bundled with the application -- in contrast, the release bundle provided by Capa is created via PyInstaller and seemingly includes everything out of the box, which I think results in a better UX for anyone who would want to use this package.

I added a (not yet working) test to this package -- once I get the test working, I'll mark the PR as ready again.
