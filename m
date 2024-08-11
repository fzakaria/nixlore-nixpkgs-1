From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crackmapexec: Fails to run with python 3.12 due to missing imp module
Date: Sun, 11 Aug 2024 20:32:58 +0000
Message-ID: <333529.c2282881019@nixpkgs.nixlore.dev>
In-Reply-To: <333529@nixpkgs.nixlore.dev>
References: <333529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333529#issuecomment-2282881019
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if removal was the best choice for this tool but maybe `netexec` has all the features that `crackmapexec` had so it's alright. 

It's just that I'm not aware if there are any bugs that are not in `crackmapexec` that are in `netexec` but I understand why removal makes sense since later we'll move onto later version of Python such as 3.13 and further more
