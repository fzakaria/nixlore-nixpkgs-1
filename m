From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: samsung-unified-linux-driver
Date: Fri, 16 Aug 2024 12:58:30 +0000
Message-ID: <285237.c2293465324@nixpkgs.nixlore.dev>
In-Reply-To: <285237@nixpkgs.nixlore.dev>
References: <285237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285237#issuecomment-2293465324
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had this same issue, but can also confirm its not the fault of Nix. 

Sometimes the download mirrors just dont work for a tiny bit or refuse to let you download the file and that causes this issue. 
All i had to do to "fix" this is, is trying again after 10 minutes and it worked flawlessly. 

@jezcope Since this is an issue that comes from infrastructure that has nothing to do with Nix, i would like to close this issue, are you ok with that?
