From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Sun, 10 Nov 2024 19:07:02 +0000
Message-ID: <355020.c2466849339@nixpkgs.nixlore.dev>
In-Reply-To: <355020@nixpkgs.nixlore.dev>
References: <355020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355020#issuecomment-2466849339
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thx for the pr.
but you might want to cross check the contribution guide which was linked on the todo list in the pr template that you removed.
The pr does not match the commit message rules (it should be something like `package-name: what you changed`) and PR should target master branch and not one of the tested ci branches.

edit: i can in the meantime confirm that the pr does what its claiming.
So in the past, due to having the version included into the compat tools name steam did not detect that it was basically an older version and thus removed the compatibility setting in steam.
With the patch the tool is just called "GE-Proton" and steam does not care that the version had changed and keeps its settings.

So once the formal part is fixed, i will approve the pr.
