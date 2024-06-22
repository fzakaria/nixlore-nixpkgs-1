From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sat, 22 Jun 2024 20:42:48 +0000
Message-ID: <316536.c2184183477@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2184183477
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liam-murphy14  Well that explains it, i dont specify the path of the chromedriver, i just do "uc.Chrome()" and it fails.

And honestly, i dont think forcing everyone using this to hardcode a path in one way or another is a solution.
This would mean that you have to edit lots and lots, if not all pieces of software using undetected-chromedriver to be compatible with this package. And the prospect of editing every single piece of software to be able to use it is just not a solution.

I dont really know what the best solution for this is, but one that i can think of is patching the package to use the included chromedriver if nothing is specified by the user instead. Extend the automatic search so to say.
