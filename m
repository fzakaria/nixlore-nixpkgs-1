From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 17:59:24 +0000
Message-ID: <302611.c2043345812@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#issuecomment-2043345812
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it seems that to run srs you need to have a populated objs folder, with the nginx folder which contains the webpage. 

I assume that the default webpage is meant to be edited, right? So probably this program is already well packaged, but you are missing the objs folder, that you can copy from this same derivation. 
Am I in the wrong?

![image](https://github.com/NixOS/nixpkgs/assets/6445619/0546118e-265a-477a-b554-56fe6ad6b18c)


it seems like specifically it asks to ./objs so it seems like it.
If needed we could add a helper-program that copies the default objs folder into the current directory.
