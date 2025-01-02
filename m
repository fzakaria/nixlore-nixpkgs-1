From: "jq-bb" <jq-bb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grub2
Date: Thu, 02 Jan 2025 19:07:28 +0000
Message-ID: <346264.c2568242242@nixpkgs.nixlore.dev>
In-Reply-To: <346264@nixpkgs.nixlore.dev>
References: <346264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2568242242
X-GitHub-Login: jq-bb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will likely cause a lot of build failures without cache.

I'm a user who is facing these build failures with a my own binary cache.

**question**: Is there a recommended workaround for people using a private cache / can't pull from the public Nix cache? 


@thundertheidiot it seemed like you were on right path looking into the actual savannah pull? 

``` 
https://git.savannah.gnu.org/cgit/gnulib.git/snapshot/gnulib-9f48fb992a3d7e96610c4ce8be969cff2d61a01b.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
 ```

The link in the derivation seems to be malformed when I manually pull out the link that is tried by the derivation. 

https://git.savannah.gnu.org/cgit/gnulib.git/snapshot/gnulib-9f48fb992a3d7e96610c4ce8be969cff2d61a01b.tar.gz

https://lists.gnu.org/archive/html/savannah-users/2024-09/msg00009.html

Thank you!
