From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add unrar license and use
Date: Sat, 20 Jul 2024 17:13:35 +0000
Message-ID: <328698.c2241229491@nixpkgs.nixlore.dev>
In-Reply-To: <328698@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698#issuecomment-2241229491
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... well, IANAL but from what I understand of this license text... if we were to 

1. take `unrarsrc-7.0.9.tar.gz` 
2. delete everything from `license.txt` except paragraph 2 
3. add a comment at the top of the file with a copy of paragraph 2 
4. create a new archive of the result

then we, while complying with the original license, will have an archive containing UnRAR source code and relieve any recipients of said new archive from ever seeing or having to comply with paragraph 6.

I should point out that e.g. `john` does not include the original 6-paragraph license text at all, but only the second paragraph. Not sure what other software using this code does, but might be worth looking at this license as effectively consisting only of paragraph 2, or even of there being two separate licenses at play here (original 6-paragraph and 2nd-paragraph-only for derivative code).

Edit: Sorry, yes I agree that this is splitting hairs.
